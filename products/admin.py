from django.contrib import admin

from core import admin_widgets  # noqa: F401  (đổi ô chọn ngày giờ cho mọi trang admin, phải nhập trước)
from django.contrib.admin import helpers
from django.db.models import Avg, Count, F, Q
from django.template.response import TemplateResponse
from django.utils.html import format_html

from .admin_forms import DiscountForm, ProductAdminForm, RestockForm
from .constants import LOW_STOCK
from .models import Category, Ingredient, Product, ProductIngredient, ProductSize, Review
from .pricing import calc_new_price


@admin.register(Category) # Thêm danh mục Bước 1 
class CategoryAdmin(admin.ModelAdmin):
    list_display = ("name", "so_banh")
    fields = ("name",)

    def get_queryset(self, request):
        return super().get_queryset(request).annotate(_n=Count("products"))

    @admin.display(description="Số bánh", ordering="_n")
    def so_banh(self, obj):
        return obj._n


#  Lọc sản phẩm theo tình trạng tồn kho
class StockFilter(admin.SimpleListFilter):
    title = "Tồn kho"
    parameter_name = "kho"

    def lookups(self, request, model_admin):
        return [
            ("out", "Hết hàng"),
            ("low", f"Sắp hết (còn ≤ {LOW_STOCK})"),
            ("ok", "Còn đủ hàng"),
        ]

    def queryset(self, request, queryset):
        if self.value() == "out":
            return queryset.filter(stock=0)
        if self.value() == "low":
            return queryset.filter(stock__gt=0, stock__lte=LOW_STOCK)
        if self.value() == "ok":
            return queryset.filter(stock__gt=LOW_STOCK)
        return queryset


@admin.register(Ingredient)
class IngredientAdmin(admin.ModelAdmin):
    list_display = ("name", "unit", "is_allergen", "note")
    list_editable = ("is_allergen",)
    list_filter = ("is_allergen", "unit")
    search_fields = ("name",) # Tìm kiếm theo tên bánh

# UC15 - Khai báo thành phần và nguyên liệu của bánh
class ProductIngredientInline(admin.TabularInline):
    model = ProductIngredient
    extra = 1
    autocomplete_fields = ("ingredient",)

# UC15 - Khai báo kích thước và giá theo cỡ bánh
class ProductSizeInline(admin.TabularInline):
    model = ProductSize
    extra = 0

# UC15 - Lớp chính quản lý sản phẩm 
@admin.register(Product)
class ProductAdmin(admin.ModelAdmin):
    form = ProductAdminForm
    inlines = [ProductSizeInline, ProductIngredientInline]

    list_display = ("thumb", "name", "category", "price", "stock", "stock_badge", "is_available", "rating_info") # Hiển thị danh sách sản phẩm

    list_display_links = ("thumb", "name") # Liên kết đến trang chi tiết chỉnh sửa

    list_editable = ("price", "stock", "is_available")  # sửa nhanh ngay trên danh sách

    list_filter = ("category", "is_available", StockFilter) # Lọc sản phẩm
    
    search_fields = ("name",)
    list_per_page = 20 # Hiển thị 20 sản phẩm mỗi trang
    readonly_fields = ("image_preview",)

    fieldsets = (
        ("Thông tin bán hàng", {"fields": (("category", "name"), ("price", "stock"), "is_available")}),
        ("Mô tả và hình ảnh", {"fields": ("description", "image", "image_preview")}),
        ("Hình dạng và cỡ (chỉ cho bánh không cố định, ví dụ bánh kem)", {
            "fields": ("shapes",),
            "description": "Khai báo hình dạng ở đây. Các cỡ (cm) và giá từng cỡ thêm ở bảng “Cỡ bánh” nằm ở cuối trang, "
                           "ngay dưới phần Thông tin sản phẩm. Để trống cả hai thì bánh bán như bình thường. "
                           "Nếu có cỡ, giá ở trên nên đặt bằng giá cỡ nhỏ nhất.",
        }),
        ("Thông tin sản phẩm", {"fields": (("weight", "shelf_life"), "storage")}),
    ) # UC15 - Phân nhóm các trường nhập liệu khi thêm và sửa sản phẩm

    actions = ["act_hide", "act_show", "act_price", "act_restock"] # Các thao tác quản lý sản phẩm hàng loạt

    def get_queryset(self, request):
        visible = Q(reviews__is_visible=True)
        return super().get_queryset(request).annotate(
            _avg=Avg("reviews__rating", filter=visible),
            _n=Count("reviews", filter=visible),
        )

    def formfield_for_dbfield(self, db_field, request, **kwargs):
        field = super().formfield_for_dbfield(db_field, request, **kwargs)
        if db_field.name in ("price", "stock"):
            # Gắn class chung để CSS làm các ô nhập số đều, gọn
            field.widget.attrs["class"] = (field.widget.attrs.get("class", "") + " bn-num").strip()
            field.widget.attrs["min"] = 0
        return field

    # ---------- Cột trong danh sách ----------
    @admin.display(description="Ảnh")
    def thumb(self, obj):
        if obj.image:
            return format_html(
                '<img src="{}" style="width:64px;height:48px;object-fit:cover;border-radius:6px;">',
                obj.image.url,
            )
        return "—"

    @admin.display(description="Xem trước ảnh")
    def image_preview(self, obj):
        if obj and obj.image:
            return format_html('<img src="{}" style="max-width:240px;border-radius:10px;">', obj.image.url)
        return "Chưa có ảnh"

    @admin.display(description="Đánh giá", ordering="_avg")
    def rating_info(self, obj):
        if obj._n:
            return f"{obj._avg:.1f} ★ ({obj._n})"
        return "—"

    @admin.display(description="Tình trạng kho", ordering="stock")
    def stock_badge(self, obj):
        if obj.stock == 0:
            css, text = "bn-st-out", "Hết hàng"
        elif obj.stock <= LOW_STOCK:
            css, text = "bn-st-low", f"Sắp hết ({obj.stock})"
        else:
            css, text = "bn-st-ok", "Còn hàng"
        return format_html('<span class="bn-badge {}">{}</span>', css, text)

    # ---------- Thao tác hàng loạt ----------
    @staticmethod
    def _ids(queryset):
        return list(queryset.values_list("pk", flat=True))

    def _confirm_page(self, request, queryset, form, action_name, title, intro):
        """Trang xác nhận có ô nhập (phần trăm, số lượng...) trước khi áp dụng."""
        return TemplateResponse(request, "products/admin_bulk_form.html", {
            **self.admin_site.each_context(request),
            "title": title,
            "opts": self.model._meta,
            "intro": intro,
            "form": form,
            "products": queryset,
            "action_name": action_name,
            "selected": request.POST.getlist(helpers.ACTION_CHECKBOX_NAME),
            "select_across": request.POST.get("select_across", "0"),
            "cancel_url": request.get_full_path(),
        })

    # UC15 - Ngừng bán sản phẩm
    @admin.action(description="Ẩn khỏi cửa hàng")
    def act_hide(self, request, queryset):
        n = Product.objects.filter(pk__in=self._ids(queryset)).update(is_available=False)
        self.message_user(request, f"Đã ẩn {n} sản phẩm khỏi cửa hàng.", "success")

    # UC15 - Mở bán lại sản phẩm
    @admin.action(description="Hiện lên cửa hàng")
    def act_show(self, request, queryset):
        n = Product.objects.filter(pk__in=self._ids(queryset)).update(is_available=True)
        self.message_user(request, f"Đã hiện {n} sản phẩm lên cửa hàng.", "success")

    @admin.action(description="Giảm / tăng giá theo %%…") # Tăng hoặc giảm giá sản phẩm hàng loạt theo phần trăm
    def act_price(self, request, queryset):

        if "apply" in request.POST:
            form = DiscountForm(request.POST)
            if form.is_valid():
                data = form.cleaned_data
                changed = 0
                for product in Product.objects.filter(pk__in=self._ids(queryset)):
                    new_price = calc_new_price(product.price, data["percent"], data["direction"], data["round_to"])
                    if new_price != product.price:
                        product.price = new_price
                        product.save(update_fields=["price", "updated_at"])
                        changed += 1
                verb = "Giảm" if data["direction"] == "down" else "Tăng"
                self.message_user(request, f"{verb} {data['percent']}% giá cho {changed} sản phẩm.", "success")
                return None
        else:
            form = DiscountForm()
        return self._confirm_page(
            request, queryset, form, "act_price", "Giảm / tăng giá hàng loạt",
            "Giá hiện tại sẽ được thay đổi trực tiếp và không có giá gốc để khôi phục. "
            "Hãy kiểm tra danh sách bên dưới trước khi áp dụng.",
        )

    @admin.action(description="Nhập thêm hàng (cộng vào tồn kho)…") # Nhập thêm hàng và cập nhật số lượng tồn kho
    def act_restock(self, request, queryset):
        if "apply" in request.POST:
            form = RestockForm(request.POST)
            if form.is_valid():
                qty = form.cleaned_data["quantity"]
                n = Product.objects.filter(pk__in=self._ids(queryset)).update(stock=F("stock") + qty) # Cộng số lượng nhập vào tồn kho hiện tại
                self.message_user(request, f"Đã nhập thêm {qty} vào tồn kho của {n} sản phẩm.", "success")
                return None
        else:
            form = RestockForm()
        return self._confirm_page(
            request, queryset, form, "act_restock", "Nhập thêm hàng",
            "Số lượng nhập sẽ được cộng vào tồn kho của từng sản phẩm bên dưới.",
        )


@admin.register(Review)
class ReviewAdmin(admin.ModelAdmin):
    list_display = ("product", "user", "rating", "short_comment", "is_visible", "created_at")
    list_editable = ("is_visible",)          # bỏ tick để ẩn nhận xét không phù hợp
    list_filter = ("rating", "is_visible", "created_at")
    search_fields = ("product__name", "user__username", "comment")
    readonly_fields = ("created_at", "updated_at")

    @admin.display(description="Nhận xét")
    def short_comment(self, obj):
        return (obj.comment[:60] + "…") if len(obj.comment) > 60 else obj.comment
