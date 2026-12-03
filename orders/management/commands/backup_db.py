"""Sao lưu cơ sở dữ liệu MySQL (và tùy chọn cả thư mục media) bằng một lệnh.

  python manage.py backup_db                  -> database/backup/banhngot_YYYYMMDD_HHMM.sql
  python manage.py backup_db --with-media     -> thêm file media_YYYYMMDD_HHMM.zip (ảnh sản phẩm, ảnh mẫu)
  python manage.py backup_db --out D:\\sao-luu  -> lưu vào thư mục khác

Cần có chương trình `mysqldump` (đi kèm MySQL). Khôi phục: xem mục "Sao lưu và khôi phục" trong README.
"""
import glob
import os
import shutil
import subprocess
import zipfile
from datetime import datetime
from pathlib import Path

from django.conf import settings
from django.core.management.base import BaseCommand, CommandError

COMMON_PATHS = [
    r"C:\Program Files\MySQL\MySQL Server *\bin\mysqldump.exe",
    r"C:\Program Files (x86)\MySQL\MySQL Server *\bin\mysqldump.exe",
    r"C:\xampp\mysql\bin\mysqldump.exe",
    "/usr/bin/mysqldump",
    "/usr/local/mysql/bin/mysqldump",
]


def find_mysqldump():
    found = shutil.which("mysqldump")
    if found:
        return found
    for pattern in COMMON_PATHS:
        matches = sorted(glob.glob(pattern))
        if matches:
            return matches[-1]
    return None


class Command(BaseCommand):
    help = "Sao lưu cơ sở dữ liệu MySQL ra file .sql (thêm --with-media để nén cả thư mục media)"

    def add_arguments(self, parser):
        parser.add_argument("--out", help="Thư mục lưu file sao lưu (mặc định: database/backup)")
        parser.add_argument("--with-media", action="store_true", help="Nén thêm thư mục media (ảnh sản phẩm, ảnh mẫu)")

    def handle(self, *args, **options):
        db = settings.DATABASES["default"]
        if "mysql" not in db["ENGINE"]:
            raise CommandError("Lệnh này chỉ dùng cho MySQL.")
        exe = find_mysqldump()
        if not exe:
            raise CommandError(
                "Không tìm thấy mysqldump. Hãy thêm thư mục bin của MySQL "
                r"(ví dụ C:\Program Files\MySQL\MySQL Server 8.0\bin) vào biến môi trường PATH rồi mở lại terminal.")

        out_dir = Path(options["out"]) if options["out"] else Path(settings.BASE_DIR) / "database" / "backup"
        out_dir.mkdir(parents=True, exist_ok=True)
        stamp = datetime.now().strftime("%Y%m%d_%H%M")
        sql_path = out_dir / f"{db['NAME']}_{stamp}.sql"

        command = [
            exe, f"--host={db.get('HOST') or '127.0.0.1'}", f"--port={db.get('PORT') or 3306}",
            f"--user={db['USER']}", "--single-transaction", "--no-tablespaces",
            "--default-character-set=utf8mb4", f"--result-file={sql_path}", db["NAME"],
        ]
        env = dict(os.environ, MYSQL_PWD=str(db.get("PASSWORD") or ""))   # không để mật khẩu trên dòng lệnh
        result = subprocess.run(command, env=env, capture_output=True, text=True)
        if result.returncode != 0:
            if sql_path.exists():
                sql_path.unlink()
            raise CommandError(f"mysqldump báo lỗi: {result.stderr.strip() or 'không rõ nguyên nhân'}")
        self.stdout.write(self.style.SUCCESS(f"Đã sao lưu CSDL: {sql_path} ({sql_path.stat().st_size // 1024} KB)"))

        if options["with_media"]:
            media_root = Path(settings.MEDIA_ROOT)
            if not media_root.exists():
                self.stdout.write("Chưa có thư mục media, bỏ qua.")
                return
            zip_path = out_dir / f"media_{stamp}.zip"
            with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as zf:
                for file in media_root.rglob("*"):
                    if file.is_file():
                        zf.write(file, file.relative_to(media_root.parent))
            self.stdout.write(self.style.SUCCESS(f"Đã nén thư mục media: {zip_path} ({zip_path.stat().st_size // 1024} KB)"))
