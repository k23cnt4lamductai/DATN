from django.test import TestCase
from django.urls import reverse

from orders.models import Order
from products.models import Category, Product, ProductSize


class CartOptionsTests(TestCase):
    """Bánh kem chọn hình dạng + cỡ: giá theo cỡ, dòng giỏ riêng, tồn kho tính chung, ghi vào đơn."""

    def setUp(self):
        self.cake = Product.objects.create(
            category=Category.objects.create(name="Bánh kem"), name="Bánh kem thử",
            price=300000, stock=5, shapes="Tròn, Vuông")
        self.s16 = ProductSize.objects.create(product=self.cake, size_cm=16, price=300000)
        self.s20 = ProductSize.objects.create(product=self.cake, size_cm=20, price=400000)
        self.plain = Product.objects.create(category=self.cake.category, name="Bánh thường", price=20000, stock=9)

    def add(self, product, **data):
        return self.client.post(reverse("orders:cart_add", args=[product.id]), {"quantity": 1, **data})

    def cart_rows(self):
        return self.client.get(reverse("orders:cart")).context["items"]

    def test_thieu_hoac_sai_tuy_chon_khong_vao_gio(self):
        self.add(self.cake)
        self.add(self.cake, shape="Trái tim", size=self.s16.id)
        self.add(self.cake, shape="Tròn", size=9999)
        self.assertEqual(self.cart_rows(), [])

    def test_cung_banh_khac_co_la_hai_dong_gia_theo_co(self):
        self.add(self.cake, shape="Tròn", size=self.s16.id)
        self.add(self.cake, shape="Tròn", size=self.s20.id)
        rows = self.cart_rows()
        self.assertEqual([r["price"] for r in rows], [300000, 400000])
        self.assertEqual(rows[1]["options"], "Tròn · 20 cm")

    def test_ton_kho_tinh_chung_moi_co(self):
        for _ in range(4):
            self.add(self.cake, shape="Tròn", size=self.s16.id)
        self.add(self.cake, shape="Vuông", size=self.s20.id, quantity=3)
        self.assertEqual(sum(r["quantity"] for r in self.cart_rows()), 5)   # kho chỉ còn 5

    def test_banh_khong_tuy_chon_van_them_binh_thuong(self):
        self.add(self.plain)
        self.assertEqual(self.cart_rows()[0]["options"], "")

    def test_dat_hang_luu_co_va_gia_theo_co(self):
        self.add(self.cake, shape="Vuông", size=self.s20.id)
        self.client.post(reverse("orders:checkout"), {
            "full_name": "An", "phone": "0912345678", "address": "Hà Nội", "payment_method": "cod"})
        item = Order.objects.get().items.get()
        self.assertEqual((item.options, item.price), ("Vuông · 20 cm", 400000))
        self.assertEqual(item.display_name, "Bánh kem thử (Vuông · 20 cm)")


class CouponOncePerUserTests(TestCase):
    def test_moi_tai_khoan_chi_dung_ma_mot_lan(self):
        from django.contrib.auth import get_user_model
        from orders.models import Coupon
        from orders.views import _coupon_used
        user = get_user_model().objects.create_user("an", password="Matkhau@123")
        Coupon.objects.create(code="ONCE", kind=Coupon.Kind.FIXED, value=1000)
        self.assertFalse(_coupon_used(user, "ONCE"))
        order = Order.objects.create(user=user, full_name="An", phone="0912345678", address="HN", coupon_code="ONCE")
        self.assertTrue(_coupon_used(user, "ONCE"))
        order.change_status(Order.Status.CANCELLED)       # hủy đơn thì được dùng lại
        self.assertFalse(_coupon_used(user, "ONCE"))
