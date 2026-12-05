from datetime import date
from urllib.parse import urlencode

from django.contrib import admin
from django.core.exceptions import PermissionDenied, ValidationError
from django.core.paginator import Paginator
from django.db.models import Count
from django.http import HttpResponseNotAllowed
from django.shortcuts import get_object_or_404, redirect
from django.template.response import TemplateResponse
from django.urls import path, reverse
from django.utils import timezone
from django.utils.html import format_html, format_html_join
from django.utils.http import url_has_allowed_host_and_scheme

from core.templatetags.vnd import vnd

from .models import Coupon, CustomRequest, CustomRequestImage, Order, OrderItem
from .reports import build_customers, build_day_report, build_history

S = Order.Status
# Các nút bấm nhanh theo từng trạng thái: (trạng thái mới, chữ trên nút)
NEXT_STEPS = {
    S.PENDING.value: [(S.CONFIRMED.value, "Xác nhận"), (S.CANCELLED.value, "Hủy")],
    S.CONFIRMED.value: [(S.DELIVERING.value, "Giao hàng"), (S.CANCELLED.value, "Hủy")],
    S.DELIVERING.value: [(S.COMPLETED.value, "Hoàn thành"), (S.CANCELLED.value, "Hủy")],
    S.COMPLETED.value: [],
    S.CANCELLED.value: [(S.PENDING.value, "Khôi phục")],
}


class OrderItemInline(admin.TabularInline):
    model = OrderItem
    extra = 0
    fields = ("product", "product_name", "price", "quantity")


@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display = (
        "id", "full_name", "phone", "total_vnd", "payment_method", "is_paid",
        "status_badge", "created_at", "action_buttons",
    )
    list_display_links = ("id", "full_name")
    list_editable = ("is_paid",)
    list_filter = ("status", "payment_method", "is_paid", "created_at")
    search_fields = ("full_name", "phone", "email")
    fieldsets = (
        ("Người nhận", {"fields": ("tai_khoan", ("full_name", "phone"), "email", "address", "delivery_date", "note")}),
        ("Trạng thái và thanh toán", {"fields": (("status", "payment_method"), "is_paid")}),
        ("Giá trị đơn hàng", {"fields": ("ma_giam_gia", "uu_dai_vip", "tong_tien")}),
        ("Thông tin khác", {"fields": (("created_at", "cap_nhat"), "invoice_link")}),
    )
    # Các số tiền do hệ thống tính lúc đặt hàng nên chỉ xem, không sửa tay (tổng tiền tự cập nhật khi sửa chi tiết đơn)
    readonly_fields = ("tai_khoan", "ma_giam_gia", "uu_dai_vip", "tong_tien", "created_at", "cap_nhat", "invoice_link")
    inlines = [OrderItemInline]
    actions = None          # không dùng thao tác hàng loạt: mỗi dòng đã có sẵn nút chuyển trạng thái

    def save_related(self, request, form, formsets, change):
        super().save_related(request, form, formsets, change)
        form.instance.recalculate_total()  # cập nhật tổng tiền sau khi lưu các dòng chi tiết

    # ---------- Cột trong danh sách ----------
    @admin.display(description="Tổng tiền", ordering="total")
    def total_vnd(self, obj):
        return vnd(obj.total)

    @admin.display(description="Trạng thái", ordering="status")
    def status_badge(self, obj):
        return format_html('<span class="bn-badge bn-st-{}">{}</span>', obj.status, obj.get_status_display())

    @admin.display(description="Thao tác")
    def action_buttons(self, obj):
        buttons = []
        for new_status, label in NEXT_STEPS.get(obj.status, []):
            url = reverse("admin:orders_order_status", args=[obj.pk, new_status])
            if new_status == S.CANCELLED.value:
                css, confirm = "bn-btn-danger", f"Hủy đơn #{obj.pk}? Tồn kho sẽ được hoàn lại."
            elif new_status == S.PENDING.value:
                css, confirm = "bn-btn-ghost", f"Khôi phục đơn #{obj.pk}? Tồn kho sẽ bị trừ lại."
            else:
                css, confirm = "", ""
            buttons.append(format_html(
                '<button type="button" class="bn-btn {}" data-bn-post="{}" data-confirm="{}">{}</button>',
                css, url, confirm, label,
            ))
        buttons.append(format_html(
            '<a class="bn-btn bn-btn-ghost" href="{}?print=1" target="_blank" rel="noopener">In</a>',
            reverse("admin:orders_order_invoice", args=[obj.pk]),
        ))
        return format_html_join("", "{}", ((b,) for b in buttons))

    @admin.display(description="Tài khoản")
    def tai_khoan(self, obj):
        if obj and obj.user_id:
            return obj.user.get_username()
        return "Khách vãng lai (không đăng nhập)"

    @admin.display(description="Mã giảm giá")
    def ma_giam_gia(self, obj):
        if obj and obj.coupon_code:
            return f"{obj.coupon_code} (giảm {vnd(obj.discount)})"
        return "Không dùng"

    @admin.display(description="Ưu đãi VIP")
    def uu_dai_vip(self, obj):
        if obj and obj.vip_level and obj.vip_discount:
            return f"VIP {obj.vip_level} (giảm {vnd(obj.vip_discount)})"
        return "Không có"

    @admin.display(description="Tổng tiền khách trả")
    def tong_tien(self, obj):
        return vnd(obj.total) if obj and obj.pk else "Tự tính theo chi tiết đơn"

    @admin.display(description="Cập nhật lần cuối")
    def cap_nhat(self, obj):
        if not obj or not obj.updated_at:
            return "—"
        return timezone.localtime(obj.updated_at).strftime("%H:%M %d/%m/%Y")

    @admin.display(description="Hóa đơn")
    def invoice_link(self, obj):
        if not obj or not obj.pk:
            return "—"
        return format_html(
            '<a class="bn-btn bn-btn-ghost" href="{}?print=1" target="_blank" rel="noopener">🖨 In hóa đơn</a>',
            reverse("admin:orders_order_invoice", args=[obj.pk]),
        )

    # ---------- Các trang tùy chỉnh trong admin ----------
    def get_urls(self):
        wrap = self.admin_site.admin_view
        custom = [
            path("bao-cao/", wrap(self.report_view), name="orders_order_report"),
            path("khach-hang/", wrap(self.customers_view), name="orders_order_customers"),
            path("<int:pk>/in/", wrap(self.invoice_view), name="orders_order_invoice"),
            path("<int:pk>/trang-thai/<str:new_status>/", wrap(self.status_view), name="orders_order_status"),
        ]
        return custom + super().get_urls()

    def report_view(self, request):
        """Báo cáo doanh thu theo ngày: /admin/orders/order/bao-cao/"""
        if not self.has_view_permission(request):
            raise PermissionDenied

        today = timezone.localdate()
        try:
            day = date.fromisoformat(request.GET.get("date", ""))
        except ValueError:
            day = today  # không chọn ngày (hoặc sai định dạng) -> hôm nay

        context = {
            **self.admin_site.each_context(request),
            "title": "Báo cáo doanh thu theo ngày",
            "opts": self.model._meta,
            "day": day,
            "today": today,
            "is_today": day == today,
            "prev_day": day.fromordinal(day.toordinal() - 1),
            "next_day": day.fromordinal(day.toordinal() + 1) if day < today else None,
            "report": build_day_report(day),
            "history": build_history(today, days=30),
        }
        return TemplateResponse(request, "orders/admin_report.html", context)

    def customers_view(self, request):
        """Danh sách khách hàng: số đơn, tổng chi tiêu."""
        if not self.has_view_permission(request):
            raise PermissionDenied

        q = request.GET.get("q", "").strip()
        rows = build_customers(q)
        vip = request.GET.get("vip", "")
        vip_counts = {n: sum(1 for r in rows if r["vip_level"] == n) for n in range(1, 6)}
        if vip == "any":
            rows = [r for r in rows if r["vip_level"]]
        elif vip in ("1", "2", "3", "4", "5"):
            rows = [r for r in rows if r["vip_level"] == int(vip)]
        page = Paginator(rows, 20).get_page(request.GET.get("page"))
        changelist = reverse("admin:orders_order_changelist")
        for row in page.object_list:
            if row["user_id"]:
                row["orders_url"] = f"{changelist}?{urlencode({'user': row['user_id']})}"
            else:
                row["orders_url"] = f"{changelist}?{urlencode({'q': row['phone'] or row['name']})}"

        context = {
            **self.admin_site.each_context(request),
            "title": "Khách hàng",
            "opts": self.model._meta,
            "q": q,
            "vip": vip,
            "vip_counts": vip_counts,
            "vip_levels": range(1, 6),
            "page": page,
            "total_customers": len(rows),
            "members": sum(1 for r in rows if r["kind"] == "member"),
            "guests": sum(1 for r in rows if r["kind"] == "guest"),
            "total_spent": sum((r["spent"] for r in rows), 0),
        }
        return TemplateResponse(request, "orders/admin_customers.html", context)

    def invoice_view(self, request, pk):
        """Hóa đơn in được: /admin/orders/order/<id>/in/"""
        if not self.has_view_permission(request):
            raise PermissionDenied
        order = get_object_or_404(Order.objects.prefetch_related("items"), pk=pk)
        return TemplateResponse(request, "orders/invoice.html", {
            "order": order,
            "items": order.items.all(),
            "auto_print": request.GET.get("print") == "1",
        })

    def status_view(self, request, pk, new_status):
        """Nút đổi trạng thái nhanh (chỉ nhận POST, có kiểm tra CSRF)."""
        if request.method != "POST":
            return HttpResponseNotAllowed(["POST"])
        if not self.has_change_permission(request):
            raise PermissionDenied

        order = get_object_or_404(Order, pk=pk)
        before = order.status
        try:
            order.change_status(new_status)
        except ValidationError as exc:
            self.message_user(request, f"Đơn #{order.pk}: " + " ".join(exc.messages), "error")
        else:
            if before != order.status:
                label = order.get_status_display()
                self.log_change(request, order, f"Đổi trạng thái sang {label}")
                self.message_user(request, f"Đơn #{order.pk}: {label}.", "success")

        target = request.META.get("HTTP_REFERER", "")
        if not url_has_allowed_host_and_scheme(
            target, allowed_hosts={request.get_host()}, require_https=request.is_secure()
        ):
            target = reverse("admin:orders_order_changelist")
        return redirect(target)


class CustomRequestImageInline(admin.TabularInline):
    model = CustomRequestImage
    extra = 0
    fields = ("xem_anh", "image")
    readonly_fields = ("xem_anh",)
    verbose_name_plural = "Ảnh mẫu khách gửi"

    @admin.display(description="Xem ảnh")
    def xem_anh(self, obj):
        if not obj or not obj.image:
            return "—"
        return format_html(
            '<a href="{0}" target="_blank"><img src="{0}" style="max-height:140px;max-width:220px;'
            'border-radius:4px;border:1px solid #e8ddd2;"></a>', obj.image.url)


@admin.register(CustomRequest)
class CustomRequestAdmin(admin.ModelAdmin):
    """Mục tiếp nhận yêu cầu đặt bánh VIP của khách VIP 3+."""
    list_display = ("id", "khach", "hang_vip", "occasion", "so_anh", "ngay_can", "ngan_sach", "bao_gia", "status", "ngay_gui")
    list_display_links = ("id", "khach")
    inlines = [CustomRequestImageInline]
    list_editable = ("status",)
    list_filter = ("status", "vip_level", "category")
    search_fields = ("user__username", "user__first_name", "user__last_name", "occasion", "flavors", "contact_phone")
    list_select_related = ("user", "category")
    list_per_page = 20
    fieldsets = (
        ("Khách hàng", {"fields": (("user", "vip_level"), "contact_phone")}),
        ("Yêu cầu của khách", {"fields": (
            ("occasion", "category"), ("servings", "needed_date", "budget"),
            "flavors", "allergies", "message_text", "design_notes")}),
        ("Xử lý của cửa hàng", {"fields": ("status", "quote_price", "shop_reply")}),
        ("Thời gian", {"fields": (("created_at", "updated_at"),)}),
    )

    def get_queryset(self, request):
        return super().get_queryset(request).annotate(_so_anh=Count("images"))

    @admin.display(description="Ảnh mẫu", ordering="_so_anh")
    def so_anh(self, obj):
        return f"{obj._so_anh} ảnh" if obj._so_anh else "—"

    def get_readonly_fields(self, request, obj=None):
        base = ("created_at", "updated_at")
        return base + ("user", "vip_level") if obj else base

    @admin.display(description="Khách hàng", ordering="user__first_name")
    def khach(self, obj):
        return obj.user.get_full_name() or obj.user.get_username()

    @admin.display(description="Hạng", ordering="vip_level")
    def hang_vip(self, obj):
        return format_html(
            '<span style="background:#f3e6c8;color:#5c2f1f;padding:2px 10px;border-radius:3px;font-size:.72rem;'
            'font-weight:600;white-space:nowrap;">★ VIP {}</span>', obj.vip_level)

    @admin.display(description="Cần nhận", ordering="needed_date")
    def ngay_can(self, obj):
        return obj.needed_date.strftime("%d/%m/%Y")

    @admin.display(description="Ngân sách", ordering="budget")
    def ngan_sach(self, obj):
        return vnd(obj.budget) if obj.budget else "—"

    @admin.display(description="Giá báo", ordering="quote_price")
    def bao_gia(self, obj):
        return vnd(obj.quote_price) if obj.quote_price else "Chưa báo"

    @admin.display(description="Ngày gửi", ordering="created_at")
    def ngay_gui(self, obj):
        return timezone.localtime(obj.created_at).strftime("%d/%m/%Y")


@admin.register(Coupon)
class CouponAdmin(admin.ModelAdmin):
    list_display = ("code", "muc_giam", "don_toi_thieu", "luot_dung", "het_han", "is_public", "is_active")
    list_editable = ("is_public", "is_active")
    list_filter = ("kind", "is_active", "is_public")
    search_fields = ("code", "description")
    readonly_fields = ("used_count",)

    @admin.display(description="Mức giảm")
    def muc_giam(self, obj):
        if obj.kind == Coupon.Kind.PERCENT:
            text = f"{obj.value}%"
            if obj.max_discount:
                text += f" (tối đa {vnd(obj.max_discount)})"
            return text
        return vnd(obj.value)

    @admin.display(description="Đơn tối thiểu", ordering="min_order")
    def don_toi_thieu(self, obj):
        return vnd(obj.min_order) if obj.min_order else "Không"

    @admin.display(description="Hết hạn", ordering="ends_at")
    def het_han(self, obj):
        return timezone.localtime(obj.ends_at).strftime("%d/%m/%Y") if obj.ends_at else "Không giới hạn"

    @admin.display(description="Lượt dùng")
    def luot_dung(self, obj):
        return f"{obj.used_count}/{obj.usage_limit}" if obj.usage_limit is not None else f"{obj.used_count}/∞"


# ---- Tên trang quản trị + trang tổng quan (doanh thu, đơn mới, bánh sắp hết) ----
admin.site.site_header = "Quản trị Tài Bakery"
admin.site.site_title = "Tài Bakery"
admin.site.index_title = "Tổng quan"
admin.site.index_template = "orders/admin_index.html"
