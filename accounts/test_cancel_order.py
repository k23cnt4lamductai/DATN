from django.contrib.auth import get_user_model
from django.test import TestCase
from django.urls import reverse

from orders.models import Coupon, Order, OrderItem
from products.models import Category, Product

User = get_user_model()


class CancelOrderTests(TestCase):
    """Khách tự hủy đơn: chỉ đơn của mình, chỉ khi "Chờ xác nhận", tự hoàn kho và lượt dùng mã."""

    def setUp(self):
        self.user = User.objects.create_user("an", password="Matkhau@123")
        self.other = User.objects.create_user("binh", password="Matkhau@123")
        self.product = Product.objects.create(
            category=Category.objects.create(name="Bánh kem"), name="Bánh thử", price=100000, stock=8)
        self.coupon = Coupon.objects.create(code="TEST10", kind=Coupon.Kind.FIXED, value=10000, used_count=1)
        self.client.force_login(self.user)

    def make_order(self, status=Order.Status.PENDING, **extra):
        order = Order.objects.create(user=self.user, full_name="An", phone="0912345678",
                                     address="Hà Nội", total=200000, status=status, **extra)
        OrderItem.objects.create(order=order, product=self.product, product_name="Bánh thử",
                                 price=100000, quantity=2)
        return order

    def cancel(self, order):
        return self.client.post(reverse("accounts:order_cancel", args=[order.pk]))

    def test_huy_don_cho_xac_nhan_hoan_kho_va_luot_dung_ma(self):
        order = self.make_order(coupon_code="TEST10")
        r = self.cancel(order)
        self.assertRedirects(r, reverse("accounts:order_detail", args=[order.pk]))
        order.refresh_from_db()
        self.product.refresh_from_db()
        self.coupon.refresh_from_db()
        self.assertEqual(order.status, Order.Status.CANCELLED)
        self.assertEqual(self.product.stock, 10)       # 8 + 2 bánh trong đơn
        self.assertEqual(self.coupon.used_count, 0)    # trả lại 1 lượt dùng mã

    def test_khong_huy_don_da_xac_nhan(self):
        order = self.make_order(status=Order.Status.CONFIRMED)
        self.cancel(order)
        order.refresh_from_db()
        self.product.refresh_from_db()
        self.assertEqual(order.status, Order.Status.CONFIRMED)
        self.assertEqual(self.product.stock, 8)

    def test_khong_huy_don_da_thanh_toan(self):
        order = self.make_order(is_paid=True)
        self.cancel(order)
        order.refresh_from_db()
        self.assertEqual(order.status, Order.Status.PENDING)

    def test_khong_huy_duoc_don_cua_nguoi_khac(self):
        order = self.make_order()
        self.client.force_login(self.other)
        self.assertEqual(self.cancel(order).status_code, 404)
        order.refresh_from_db()
        self.assertEqual(order.status, Order.Status.PENDING)

    def test_chi_nhan_phuong_thuc_post(self):
        order = self.make_order()
        r = self.client.get(reverse("accounts:order_cancel", args=[order.pk]))
        self.assertEqual(r.status_code, 405)

    def test_bam_huy_hai_lan_khong_hoan_kho_hai_lan(self):
        order = self.make_order()
        self.cancel(order)
        self.cancel(order)
        self.product.refresh_from_db()
        self.assertEqual(self.product.stock, 10)

    def test_nut_huy_hien_dung_luc(self):
        order = self.make_order()
        url = reverse("accounts:order_detail", args=[order.pk])
        self.assertContains(self.client.get(url), "Hủy đơn hàng")
        self.cancel(order)
        self.assertNotContains(self.client.get(url), "Hủy đơn hàng")
