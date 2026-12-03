from datetime import datetime, timedelta, timezone as dt_timezone

from django.test import SimpleTestCase

from core import vip

NOW = datetime(2026, 12, 1, tzinfo=dt_timezone.utc)


def info(spent, idle_days):
    """Thông tin hạng của khách đã chi `spent` và lần mua gần nhất cách đây `idle_days` ngày."""
    return vip.info_for_spent(spent, NOW - timedelta(days=idle_days), NOW)


class VipTierTests(SimpleTestCase):
    def test_moc_chi_tieu_theo_hang(self):
        cases = [(0, 0), (999_999, 0), (1_000_000, 1), (1_999_999, 1), (2_000_000, 2),
                 (3_000_000, 3), (4_000_000, 4), (5_000_000, 5), (9_000_000, 5)]
        for spent, level in cases:
            self.assertEqual(vip.tier_for_spent(spent), level, spent)

    def test_giu_hang_khi_con_trong_30_ngay(self):
        result = info(3_100_000, 29)
        self.assertEqual(result["level"], 3)
        self.assertEqual(result["drops"], 0)
        self.assertEqual(result["drop_to"], 2)

    def test_ha_mot_bac_sau_30_ngay_khong_mua(self):
        result = info(3_100_000, 30)
        self.assertEqual((result["earned"], result["level"], result["drops"]), (3, 2, 1))

    def test_ha_them_mot_bac_moi_thang(self):
        self.assertEqual(info(3_100_000, 61)["level"], 1)
        self.assertEqual(info(3_100_000, 95)["level"], 0)

    def test_hang_khong_am(self):
        self.assertEqual(info(1_200_000, 400)["level"], 0)

    def test_quyen_dat_banh_theo_yeu_cau_tu_vip_3(self):
        self.assertFalse(info(2_100_000, 0)["can_custom"])      # VIP 2
        self.assertTrue(info(3_100_000, 0)["can_custom"])       # VIP 3
        self.assertFalse(info(3_100_000, 30)["can_custom"])     # bị hạ xuống VIP 2

    def test_giam_gia_va_so_luot_tang_theo_hang(self):
        discounts = [info(spent, 0)["discount"] for spent in (1_000_000, 2_000_000, 3_000_000, 4_000_000, 5_000_000)]
        self.assertEqual(discounts, sorted(discounts))
        self.assertEqual(discounts[0], 2)
        self.assertEqual(discounts[-1], 10)
        self.assertEqual(info(5_000_000, 0)["custom_quota"], 4)

    def test_tien_do_len_hang(self):
        result = info(1_500_000, 0)                 # nửa đường từ VIP 1 (1tr) tới VIP 2 (2tr)
        self.assertEqual(result["progress"], 50)
        self.assertEqual(result["remaining"], 500_000)
