"""Nạp toàn bộ dữ liệu mẫu theo đúng thứ tự bằng một lệnh:  python manage.py seed_all

Chạy lại nhiều lần không bị trùng. Bước nào lỗi sẽ được báo và bỏ qua, các bước còn lại vẫn chạy.
Tài khoản khách mẫu có mật khẩu Taibakery@123 (xem bảng in ở cuối).
"""
from django.core.management import call_command
from django.core.management.base import BaseCommand

STEPS = [
    "seed_data",      # danh mục + bánh mẫu
    "seed_extra",     # thành phần bánh, chi nhánh, tài khoản khách mẫu
    "seed_more",      # thêm bánh để mỗi danh mục có khoảng 6 sản phẩm
    "seed_content",   # tin tức, khuyến mại, tuyển dụng
    "seed_applications",  # hồ sơ ứng tuyển mẫu
    "seed_coupons",   # mã giảm giá mẫu
    "seed_orders",    # đơn hàng, đánh giá, yêu thích cho khách chưa có đơn
    "seed_reviews",   # thêm đánh giá + nhận xét
    "seed_vip",       # nâng 5 tài khoản lên VIP 1-5 + yêu cầu đặt bánh VIP mẫu
]


class Command(BaseCommand):
    help = "Nạp toàn bộ dữ liệu mẫu (sản phẩm, khách, đơn hàng, đánh giá, VIP...) theo đúng thứ tự"

    def handle(self, *args, **options):
        for name in STEPS:
            self.stdout.write(self.style.MIGRATE_HEADING(f"\n>>> {name}"))
            try:
                call_command(name)
            except Exception as exc:  # noqa: BLE001 - báo lỗi rồi chạy tiếp bước sau
                self.stderr.write(self.style.ERROR(f"    Bỏ qua {name}: {exc}"))
        self.stdout.write(self.style.SUCCESS("\nHoàn tất nạp dữ liệu mẫu."))
