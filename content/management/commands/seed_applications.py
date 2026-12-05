"""Tạo vài hồ sơ ứng tuyển mẫu cho các tin tuyển dụng hiện có.

Chạy:  python manage.py seed_applications
Chạy lại nhiều lần không bị trùng (mỗi người chỉ nộp một lần cho một vị trí).
Nếu chưa có tin tuyển dụng nào, lệnh tự chạy seed_content trước.
"""
from datetime import timedelta

from django.core.management import call_command
from django.core.management.base import BaseCommand
from django.utils import timezone

from content.models import JobApplication, JobPosting

# (họ tên, điện thoại, email, giới thiệu, đã liên hệ?, nộp cách đây bao nhiêu ngày)
APPLICANTS = [
    ("Nguyễn Thị Lan Anh", "0912345601", "lananh.nguyen@example.com",
     "Em tốt nghiệp ngành Công nghệ thực phẩm, đã có 1 năm làm bánh tại một tiệm ở Cầu Giấy. "
     "Em đi làm được ngay và có thể nhận ca sáng sớm.", True, 12),
    ("Trần Minh Quân", "0912345602", "minhquan.tran@example.com",
     "Em là sinh viên năm cuối, muốn tìm việc bán thời gian buổi tối và cuối tuần. "
     "Em giao tiếp tốt, quen làm việc nhóm và học nhanh.", True, 10),
    ("Lê Thu Trang", "0912345603", "thutrang.le@example.com",
     "Em có 2 năm kinh nghiệm bán hàng tại cửa hàng bánh kẹo, quen với thu ngân và tư vấn khách. "
     "Mong được làm việc ở môi trường thân thiện.", False, 7),
    ("Phạm Quốc Huy", "0912345604", "quochuy.pham@example.com",
     "Em từng học lớp làm bánh 6 tháng và thực tập tại một tiệm bánh ở Đống Đa. "
     "Em mong được học hỏi thêm và gắn bó lâu dài.", False, 5),
    ("Đỗ Ngọc Mai", "0912345605", "ngocmai.do@example.com",
     "Em có kinh nghiệm chạy bàn và giao hàng tại quán cà phê. Em có xe máy riêng, thuộc đường nội thành Hà Nội.", True, 9),
    ("Vũ Hoàng Nam", "0912345606", "hoangnam.vu@example.com",
     "Em muốn ứng tuyển vị trí này vì yêu thích nghề làm bánh. Hiện em đang học nghề, "
     "có thể làm việc từ thứ Hai đến thứ Sáu.", False, 3),
    ("Hoàng Thanh Hà", "0912345607", "thanhha.hoang@example.com",
     "Em tốt nghiệp trung cấp nấu ăn, từng làm phụ bếp bánh 8 tháng. Em chăm chỉ, cẩn thận và giữ vệ sinh tốt.", False, 2),
    ("Bùi Đức Anh", "0912345608", "ducanh.bui@example.com",
     "Em có kỹ năng chụp ảnh, thiết kế cơ bản và hay đăng bài giới thiệu bánh lên mạng xã hội. "
     "Em mong góp sức vào việc quảng bá thương hiệu.", False, 1),
]


class Command(BaseCommand):
    help = "Tạo hồ sơ ứng tuyển mẫu cho các tin tuyển dụng (chạy nhiều lần không bị trùng)"

    def handle(self, *args, **options):
        jobs = list(JobPosting.objects.order_by("id"))
        if not jobs:
            self.stdout.write("Chưa có tin tuyển dụng, đang chạy seed_content trước...")
            call_command("seed_content")
            jobs = list(JobPosting.objects.order_by("id"))
        if not jobs:
            self.stderr.write("Vẫn chưa có tin tuyển dụng nào. Hãy tạo tin tuyển dụng trong trang quản trị rồi chạy lại.")
            return

        now = timezone.now()
        created = 0
        for i, (name, phone, email, message, handled, days) in enumerate(APPLICANTS):
            job = jobs[i % len(jobs)]           # chia đều hồ sơ cho các vị trí
            application, is_new = JobApplication.objects.get_or_create(
                job=job, email=email,
                defaults={"full_name": name, "phone": phone, "message": message, "is_handled": handled},
            )
            if is_new:
                JobApplication.objects.filter(pk=application.pk).update(
                    created_at=now - timedelta(days=days, hours=(i * 3) % 10))
                created += 1

        self.stdout.write(self.style.SUCCESS(f"Xong. Đã thêm {created} hồ sơ ứng tuyển mới."))
        for job in jobs:
            self.stdout.write(f"  {job.title}: {job.applications.count()} hồ sơ")
        self.stdout.write("Xem ở trang quản trị > Hồ sơ ứng tuyển (tick \"Đã liên hệ\" khi đã gọi cho ứng viên).")
