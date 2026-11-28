from django import forms
from django.contrib import admin
from django.contrib.auth import get_user_model
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin
from django.contrib.auth.forms import UserChangeForm, UserCreationForm
from django.contrib.auth.models import Group, Permission
from django.core.exceptions import ValidationError
from django.db.models import Q
from django.utils import timezone
from django.utils.html import format_html

from .models import Profile

User = get_user_model()

# Ba vai trò thay cho 3 ô tick (kích hoạt / nhân viên / superuser) và danh sách quyền dài dằng dặc
ROLE_CHOICES = [
    ("customer", "Khách hàng: chỉ mua hàng trên website"),
    ("staff", "Nhân viên: vào được trang quản trị, xem / thêm / sửa nhưng không xóa dữ liệu"),
    ("admin", "Quản trị viên: toàn quyền"),
]
STAFF_GROUP = "Nhân viên"
STAFF_APPS = ("products", "orders", "content", "stores")


def staff_group():
    """Nhóm quyền của vai trò Nhân viên (tự tạo / cập nhật, không cần vào mục Nhóm)."""
    group, _ = Group.objects.get_or_create(name=STAFF_GROUP)
    perms = Permission.objects.filter(content_type__app_label__in=STAFF_APPS).filter(
        Q(codename__startswith="view_") | Q(codename__startswith="add_") | Q(codename__startswith="change_")
    )
    group.permissions.set(perms)
    return group


class RoleMixin:
    """Chuyển vai trò đã chọn thành các cờ is_staff / is_superuser + nhóm quyền."""

    def init_role(self):
        user = self.instance
        if user.pk:
            self.fields["role"].initial = "admin" if user.is_superuser else "staff" if user.is_staff else "customer"
        else:
            self.fields["role"].initial = "customer"
        labels = {
            "first_name": ("Họ tên (hoặc họ và tên đệm)", None),
            "last_name": ("Tên (có thể để trống)", None),
            "is_active": ("Đang hoạt động", "Bỏ chọn để khóa tài khoản thay vì xóa."),
        }
        for name, (label, help_text) in labels.items():
            if name in self.fields:
                self.fields[name].label = label
                self.fields[name].help_text = help_text or ""

    def clean_role(self):
        role = self.cleaned_data["role"]
        user = self.instance
        if user.pk and user.is_superuser and role != "admin":
            others = User.objects.filter(is_superuser=True, is_active=True).exclude(pk=user.pk)
            if not others.exists():
                raise ValidationError("Phải còn ít nhất một quản trị viên, không thể hạ vai trò tài khoản này.")
        return role

    def save(self, commit=True):
        user = super().save(commit=False)
        role = self.cleaned_data.get("role", "customer")
        user.is_staff = role in ("staff", "admin")
        user.is_superuser = role == "admin"
        original_save_m2m = self.save_m2m

        def save_m2m():
            original_save_m2m()
            group = staff_group()
            if role == "staff":
                user.groups.add(group)
            else:
                user.groups.remove(group)

        self.save_m2m = save_m2m
        if commit:
            user.save()
            self.save_m2m()
        return user


class UserChangeFormVN(RoleMixin, UserChangeForm):
    role = forms.ChoiceField(label="Vai trò", choices=ROLE_CHOICES, widget=forms.RadioSelect)

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.init_role()


class UserCreationFormVN(RoleMixin, UserCreationForm):
    role = forms.ChoiceField(label="Vai trò", choices=ROLE_CHOICES, widget=forms.RadioSelect)

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.init_role()


class RoleFilter(admin.SimpleListFilter):
    title = "vai trò"
    parameter_name = "role"

    def lookups(self, request, model_admin):
        return [("customer", "Khách hàng"), ("staff", "Nhân viên"), ("admin", "Quản trị viên")]

    def queryset(self, request, queryset):
        value = self.value()
        if value == "admin":
            return queryset.filter(is_superuser=True)
        if value == "staff":
            return queryset.filter(is_staff=True, is_superuser=False)
        if value == "customer":
            return queryset.filter(is_staff=False, is_superuser=False)
        return queryset


class ProfileInline(admin.StackedInline):
    model = Profile
    can_delete = False
    max_num = 1
    fields = ("phone", "address", "birth_date")
    verbose_name_plural = "Liên hệ và giao hàng"


admin.site.unregister(User)


@admin.register(User)
class UserAdmin(BaseUserAdmin):
    form = UserChangeFormVN
    add_form = UserCreationFormVN
    inlines = [ProfileInline]

    list_display = ("username", "ho_ten", "email", "dien_thoai", "vai_tro", "is_active", "ngay_tham_gia")
    list_display_links = ("username", "ho_ten")
    list_filter = (RoleFilter, "is_active")
    list_select_related = ("profile",)
    search_fields = ("username", "first_name", "last_name", "email", "profile__phone")
    ordering = ("-date_joined",)
    list_per_page = 20
    filter_horizontal = ()
    readonly_fields = ("date_joined", "last_login")

    fieldsets = (
        ("Tài khoản", {"fields": ("username", "password")}),
        ("Thông tin cá nhân", {"fields": (("first_name", "last_name"), "email")}),
        ("Vai trò và trạng thái", {"fields": ("role", "is_active")}),
        ("Hoạt động", {"fields": (("date_joined", "last_login"),)}),
    )
    add_fieldsets = (
        ("Tạo tài khoản", {
            "classes": ("wide",),
            "fields": ("username", "password1", "password2", ("first_name", "last_name"), "email", "role"),
        }),
    )

    @admin.display(description="Họ tên", ordering="first_name")
    def ho_ten(self, obj):
        return obj.get_full_name() or "—"

    @admin.display(description="Điện thoại")
    def dien_thoai(self, obj):
        return getattr(getattr(obj, "profile", None), "phone", "") or "—"

    @admin.display(description="Vai trò")
    def vai_tro(self, obj):
        if obj.is_superuser:
            text, style = "Quản trị viên", "background:#f3e6c8;color:#5c2f1f"
        elif obj.is_staff:
            text, style = "Nhân viên", "background:#efe3d3;color:#7b4531"
        else:
            text, style = "Khách hàng", "background:#eaf7ef;color:#1f6b41"
        return format_html(
            '<span style="{};padding:2px 10px;border-radius:3px;font-size:.72rem;font-weight:600;'
            'text-transform:uppercase;letter-spacing:.04em;white-space:nowrap;">{}</span>', style, text)

    @admin.display(description="Tham gia", ordering="date_joined")
    def ngay_tham_gia(self, obj):
        return timezone.localtime(obj.date_joined).strftime("%d/%m/%Y")
