"""Tùy chỉnh chung cho toàn bộ trang quản trị: ô chọn ngày / giờ và chữ trên nút thêm.

Dùng ô chọn ngày / giờ có sẵn của trình duyệt cho toàn bộ trang quản trị.

Thay cho bảng lịch + đồng hồ cũ của Django (xấu, khó dùng). Module này được nhập ở đầu
products/admin.py, trước khi các lớp ModelAdmin được tạo, nên áp dụng cho mọi trang admin.
"""
from django import forms
from django.apps import apps
from django.contrib import admin
from django.db import models

admin.ModelAdmin.formfield_overrides = {
    **admin.ModelAdmin.formfield_overrides,
    models.DateTimeField: {
        "form_class": forms.DateTimeField,
        "widget": forms.DateTimeInput(attrs={"type": "datetime-local"}, format="%Y-%m-%dT%H:%M"),
    },
    models.DateField: {
        "widget": forms.DateInput(attrs={"type": "date"}, format="%Y-%m-%d"),
    },
}

# Nút "Thêm ..." ở trang danh sách: đổi "Thêm vào Mã giảm giá" thành "Thêm mã giảm giá"
admin.ModelAdmin.change_list_template = "core/admin/change_list.html"

# Tên nhóm menu: "Xác thực và ủy quyền" -> "Tài khoản" (chỉ đổi tên hiển thị, không ảnh hưởng database)
apps.get_app_config("auth").verbose_name = "Tài khoản"

# Tắt thao tác "Xóa các mục đã chọn" mặc định: dễ xóa nhầm hàng loạt, và đã có nút Xóa trong từng trang sửa.
# Nhờ vậy các danh sách không có thao tác riêng sẽ không còn thanh "Chọn thao tác / Đi đến".
admin.site.disable_action("delete_selected")
