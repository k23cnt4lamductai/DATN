# Tài Bakery – Website bán bánh ngọt

Đồ án tốt nghiệp, viết bằng Django 5.2 và MySQL 8.

## Chức năng

**Khách hàng**
- Xem, tìm kiếm, lọc theo danh mục / giá, sắp xếp và phân trang bánh; trang chi tiết có thành phần, hạn dùng, cách bảo quản.
- Giỏ hàng, đặt hàng (thanh toán khi nhận hàng hoặc chuyển khoản kèm mã QR VietQR), mã giảm giá.
- Đăng ký / đăng nhập, hồ sơ cá nhân, đổi mật khẩu, lịch sử đơn hàng, tự hủy đơn khi đơn còn "Chờ xác nhận" (tự hoàn kho và lượt dùng mã giảm giá).
- Đánh giá sao và nhận xét (chỉ khách đã mua), danh sách bánh yêu thích.
- **Hạng VIP 1–5** theo tổng chi tiêu (1 / 2 / 3 / 4 / 5 triệu): giảm giá tự động, hạng hiệu lực 1 tháng và bị hạ 1 bậc nếu không mua thêm.
- **Đặt bánh theo yêu cầu VIP** (từ VIP 3): chọn hương vị, nguyên liệu, kiểu dáng, gửi tối đa 3 ảnh mẫu; cửa hàng báo giá và phản hồi.
- Tin tức & khuyến mại, tuyển dụng (nộp hồ sơ), giới thiệu, liên hệ & chi nhánh, các trang chính sách, trang báo lỗi 404 / 500 riêng.

**Quản trị** (`/admin/`)
- Tổng quan doanh thu, báo cáo theo ngày, quản lý đơn hàng (kèm hóa đơn in), khách hàng (lọc theo hạng VIP).
- Quản lý sản phẩm, danh mục, thành phần, đánh giá, mã giảm giá, yêu cầu đặt bánh VIP, tin tức, tuyển dụng, hồ sơ ứng tuyển, chi nhánh.
- Phân quyền theo vai trò: Khách hàng / Nhân viên / Quản trị viên. Giao diện sáng – tối.

## Cài đặt

Yêu cầu: Python 3.10 trở lên (đã chạy thử với 3.13), MySQL 8.0 trở lên.

1. Chạy `database/01_create_database.sql` bằng tài khoản root của MySQL (tạo CSDL `banhngot` và tài khoản cho ứng dụng).
2. Tạo môi trường ảo và cài thư viện:
   ```
   python -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. Tạo bảng và dữ liệu mẫu:
   ```
   python manage.py migrate
   python manage.py seed_all            # toàn bộ dữ liệu mẫu (sản phẩm, khách, đơn hàng, đánh giá, VIP...)
   python manage.py createsuperuser     # tài khoản quản trị
   ```
4. Chạy web: `python manage.py runserver` rồi mở http://127.0.0.1:8000/ (trang quản trị: `/admin/`).

Tài khoản khách mẫu dùng mật khẩu `Taibakery@123`; lệnh `seed_all` in bảng tên đăng nhập ở cuối. `khach01` … `khach05` lần lượt là VIP 1 … VIP 5.

## Kiểm thử

```
python manage.py test
```

## Sao lưu và khôi phục

Sao lưu cơ sở dữ liệu (cần có `mysqldump` đi kèm MySQL):
```
python manage.py backup_db                 # lưu vào database/backup/banhngot_NgayGio.sql
python manage.py backup_db --with-media    # lưu thêm file zip của thư mục media (ảnh sản phẩm, ảnh mẫu)
```
Khôi phục từ một file sao lưu (chạy trong CMD, không phải PowerShell):
```
mysql -u root -p banhngot < database\backup\banhngot_NgayGio.sql
```
Nếu báo không tìm thấy `mysqldump`, thêm thư mục `bin` của MySQL (ví dụ `C:\Program Files\MySQL\MySQL Server 8.0\bin`) vào biến môi trường PATH rồi mở lại terminal.

## Cấu hình

- Kết nối MySQL nằm trong `config/settings.py`, hoặc đặt bằng biến môi trường `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT`. Nếu đổi mật khẩu trong file SQL thì phải đổi tương ứng ở đây.
- Thông tin cửa hàng, tài khoản nhận chuyển khoản, nội dung dải cam kết: `config/shop_info.py`.
- Mức chi tiêu, ưu đãi và thời hạn của hạng VIP: `core/vip.py`.
- Nội dung các trang chính sách: `core/policies.py`.
- Cho mọi tài khoản đánh giá được (không cần đã mua hàng): thêm `REVIEW_REQUIRE_PURCHASE = False` vào `config/settings.py`.
- Khi triển khai thật: đặt `DEBUG = False`, đổi `SECRET_KEY`, khai báo `ALLOWED_HOSTS`.

## Cấu trúc

`products` (sản phẩm, đánh giá, yêu thích) · `orders` (giỏ hàng, đơn hàng, mã giảm giá, đặt bánh VIP, báo cáo) · `accounts` (tài khoản, vai trò) · `content` (tin tức, tuyển dụng) · `stores` (chi nhánh) · `core` (giao diện dùng chung, hạng VIP, trang chính sách) · `config` (cài đặt) · `database` (script SQL)
