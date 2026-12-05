from datetime import timedelta

from django.test import SimpleTestCase
from django.utils import timezone

from orders.models import Coupon


def make(**kwargs):
    data = dict(code="TEST", kind=Coupon.Kind.PERCENT, value=10, is_active=True)
    data.update(kwargs)
    return Coupon(**data)


class CouponRuleTests(SimpleTestCase):
    def test_giam_phan_tram_co_tran(self):
        coupon = make(value=10, max_discount=50_000)
        self.assertEqual(coupon.apply_to(300_000), (30_000, None))
        self.assertEqual(coupon.apply_to(1_000_000), (50_000, None))

    def test_giam_so_tien_co_dinh_khong_vuot_tong(self):
        coupon = make(kind=Coupon.Kind.FIXED, value=20_000)
        self.assertEqual(coupon.apply_to(100_000), (20_000, None))
        self.assertEqual(coupon.apply_to(15_000), (15_000, None))

    def test_don_toi_thieu(self):
        coupon = make(min_order=200_000)
        discount, error = coupon.apply_to(150_000)
        self.assertEqual(discount, 0)
        self.assertIn("200.000", error)

    def test_het_han_chua_bat_dau_het_luot(self):
        now = timezone.now()
        self.assertIsNotNone(make(ends_at=now - timedelta(days=1)).apply_to(100_000)[1])
        self.assertIsNotNone(make(starts_at=now + timedelta(days=1)).apply_to(100_000)[1])
        self.assertIsNotNone(make(usage_limit=5, used_count=5).apply_to(100_000)[1])
        self.assertIsNotNone(make(is_active=False).apply_to(100_000)[1])


class CouponListingTests(SimpleTestCase):
    def test_mo_ta_muc_giam(self):
        self.assertEqual(make(value=12).benefit_text(), "Giảm 12%")
        self.assertEqual(make(value=10, max_discount=50_000).benefit_text(), "Giảm 10% (tối đa 50.000đ)")
        self.assertEqual(make(kind=Coupon.Kind.FIXED, value=20_000).benefit_text(), "Giảm 20.000đ")

    def test_chi_goi_y_ma_con_hieu_luc(self):
        now = timezone.now()
        self.assertTrue(make().is_listable())
        self.assertFalse(make(is_active=False).is_listable())
        self.assertFalse(make(ends_at=now - timedelta(minutes=1)).is_listable())
        self.assertFalse(make(starts_at=now + timedelta(days=1)).is_listable())
        self.assertFalse(make(usage_limit=1, used_count=1).is_listable())
        self.assertTrue(make(min_order=500_000).is_listable())   # chưa đủ mức đơn vẫn được gợi ý
