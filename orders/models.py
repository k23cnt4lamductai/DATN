import os
import uuid

from django.conf import settings
from django.core.exceptions import ValidationError
from django.db import models, transaction
from django.db.models import F
from django.utils import timezone

from products.models import Product

from .stock_rules import stock_action


class Order(models.Model):
    class Status(models.TextChoices):
        PENDING = "pending", "Chờ xác nhận"
        CONFIRMED = "confirmed", "Đã xác nhận"
        DELIVERING = "delivering", "Đang giao"
        COMPLETED = "completed", "Hoàn thành"
        CANCELLED = "cancelled", "Đã hủy"

    class PaymentMethod(models.TextChoices):
        COD = "cod", "Thanh toán khi nhận hàng"
        BANK = "bank", "Chuyển khoản"

    # Khách có thể đặt hàng không cần đăng nhập -> user cho phép null
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.SET_NULL,
        null=True, blank=True, related_name="orders", verbose_name="Tài khoản",
    )
    full_name = models.CharField("Họ tên người nhận", max_length=150)
    phone = models.CharField("Số điện thoại", max_length=20)
    email = models.EmailField("Email", blank=True)
    address = models.CharField("Địa chỉ giao hàng", max_length=255)
    note = models.TextField("Ghi chú", blank=True)
    delivery_date = models.DateField("Ngày muốn nhận", null=True, blank=True)

    payment_method = models.CharField(
        "Thanh toán", max_length=10,
        choices=PaymentMethod.choices, default=PaymentMethod.COD,
    )
    status = models.CharField(
        "Trạng thái", max_length=12,
        choices=Status.choices, default=Status.PENDING,
    )
    total = models.DecimalField("Tổng tiền (VNĐ)", max_digits=12, decimal_places=0, default=0,
                                help_text="Số tiền khách phải trả (đã trừ giảm giá).")
    coupon_code = models.CharField("Mã giảm giá", max_length=30, blank=True, default="")
    discount = models.DecimalField("Giảm giá (VNĐ)", max_digits=12, decimal_places=0, default=0)
    vip_level = models.PositiveSmallIntegerField("Hạng VIP lúc đặt", default=0)
    vip_discount = models.DecimalField("Ưu đãi VIP (VNĐ)", max_digits=12, decimal_places=0, default=0)
    is_paid = models.BooleanField("Đã thanh toán", default=False,
                                  help_text="Tick khi đã nhận được tiền chuyển khoản.")

    created_at = models.DateTimeField("Ngày đặt", auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        verbose_name = "Đơn hàng"
        verbose_name_plural = "Đơn hàng"
        ordering = ["-created_at"]

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        # Trạng thái lúc đọc từ CSDL: để biết khi nào đơn bị hủy / được khôi phục
        self._loaded_status = self.__dict__.get("status")

    def recalculate_total(self):
        items_total = sum(item.subtotal for item in self.items.all())
        self.total = max(items_total - self.discount - self.vip_discount, 0)
        self.save(update_fields=["total", "updated_at"])

    # ---------- Tồn kho theo trạng thái đơn ----------
    def _items_with_product(self):
        return self.items.select_related("product").exclude(product=None)

    def _restore_problem(self):
        """Tên bánh không đủ tồn kho để khôi phục đơn đã hủy (None nếu ổn)."""
        if self._state.adding or stock_action(self._loaded_status, self.status) != "deduct":
            return None
        for item in self._items_with_product():
            if item.product.stock < item.quantity:
                return item.product_name
        return None

    def clean(self):
        super().clean()
        name = self._restore_problem()
        if name:
            raise ValidationError(f"Không thể khôi phục đơn: “{name}” không đủ tồn kho.")

    def _adjust_stock(self, restore):
        for item in self._items_with_product():
            products = Product.objects.filter(pk=item.product_id)
            if restore:
                products.update(stock=F("stock") + item.quantity)
            elif not products.filter(stock__gte=item.quantity).update(stock=F("stock") - item.quantity):
                raise ValidationError(f"Không thể khôi phục đơn: “{item.product_name}” không đủ tồn kho.")

    def _adjust_coupon(self, restore):
        """Đơn bị hủy thì trả lại 1 lượt dùng mã giảm giá; đơn được khôi phục thì trừ lại."""
        if not self.coupon_code:
            return
        coupons = Coupon.objects.filter(code=self.coupon_code)
        if restore:
            coupons.filter(used_count__gt=0).update(used_count=F("used_count") - 1)
        else:
            coupons.update(used_count=F("used_count") + 1)

    def save(self, *args, **kwargs):
        update_fields = kwargs.get("update_fields")
        action = None
        if not self._state.adding and (update_fields is None or "status" in update_fields):
            action = stock_action(self._loaded_status, self.status)
        with transaction.atomic():
            super().save(*args, **kwargs)
            if action:
                self._adjust_stock(restore=(action == "restore"))
                self._adjust_coupon(restore=(action == "restore"))
        self._loaded_status = self.status

    def change_status(self, new_status):
        """Đổi trạng thái (tự hoàn / trừ tồn kho). Ném ValidationError nếu không làm được."""
        if new_status not in self.Status.values:
            raise ValidationError("Trạng thái không hợp lệ.")
        if new_status == self.status:
            return
        old = self.status
        self.status = new_status
        try:
            self.clean()
            self.save()
        except ValidationError:
            self.status = old
            raise

    def __str__(self):
        return f"Đơn #{self.pk} - {self.full_name}"


class OrderItem(models.Model):
    order = models.ForeignKey(
        Order, on_delete=models.CASCADE,
        related_name="items", verbose_name="Đơn hàng",
    )
    # Giữ lại tên + giá tại thời điểm mua, kể cả khi sản phẩm bị sửa/xóa sau này
    product = models.ForeignKey(
        Product, on_delete=models.SET_NULL,
        null=True, blank=True, related_name="order_items", verbose_name="Sản phẩm",
    )
    product_name = models.CharField("Tên bánh", max_length=200)
    options = models.CharField("Hình dạng / cỡ", max_length=100, blank=True, default="",
                               help_text="Ví dụ: Tròn · 16 cm. Để trống nếu bánh không có tùy chọn.")
    price = models.DecimalField("Đơn giá (VNĐ)", max_digits=10, decimal_places=0)
    quantity = models.PositiveIntegerField("Số lượng", default=1)

    class Meta:
        verbose_name = "Chi tiết đơn hàng"
        verbose_name_plural = "Chi tiết đơn hàng"

    @property
    def subtotal(self):
        return self.price * self.quantity

    @property
    def display_name(self):
        """Tên bánh kèm hình dạng / cỡ, ví dụ "Bánh kem dâu tây (Tròn · 16 cm)"."""
        return f"{self.product_name} ({self.options})" if self.options else self.product_name

    def save(self, *args, **kwargs):
        if self.product_id:
            if not self.product_name:
                self.product_name = self.product.name
            if not self.price:
                self.price = self.product.price
        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.display_name} x {self.quantity}"


def _money(value):
    return f"{int(value):,}".replace(",", ".") + "đ"


class Coupon(models.Model):
    """Mã giảm giá: giảm theo % hoặc theo số tiền cố định."""

    class Kind(models.TextChoices):
        PERCENT = "percent", "Giảm theo %"
        FIXED = "fixed", "Giảm số tiền cố định"

    code = models.CharField("Mã", max_length=30, unique=True,
                            help_text="Viết liền, không dấu. Ví dụ: TAI10 (tự đổi thành chữ hoa).")
    description = models.CharField("Mô tả", max_length=200, blank=True)
    kind = models.CharField("Loại giảm", max_length=10, choices=Kind.choices, default=Kind.PERCENT)
    value = models.PositiveIntegerField("Mức giảm", help_text="Số % (ví dụ 10) hoặc số tiền VNĐ (ví dụ 20000).")
    min_order = models.PositiveIntegerField("Đơn tối thiểu (VNĐ)", default=0)
    max_discount = models.PositiveIntegerField("Giảm tối đa (VNĐ)", null=True, blank=True,
                                               help_text="Chỉ dùng cho loại %. Để trống nếu không giới hạn.")
    starts_at = models.DateTimeField("Bắt đầu", null=True, blank=True)
    ends_at = models.DateTimeField("Kết thúc", null=True, blank=True)
    usage_limit = models.PositiveIntegerField("Số lượt dùng tối đa", null=True, blank=True,
                                              help_text="Để trống nếu không giới hạn.")
    used_count = models.PositiveIntegerField("Đã dùng", default=0)
    is_active = models.BooleanField("Đang bật", default=True)
    is_public = models.BooleanField(
        "Hiện ở giỏ hàng", default=True,
        help_text="Bật: khách thấy mã trong giỏ hàng và bấm \"Dùng\" là áp dụng ngay. "
                  "Tắt: mã riêng, chỉ khách nào được bạn gửi mã mới nhập được.")

    class Meta:
        verbose_name = "Mã giảm giá"
        verbose_name_plural = "Mã giảm giá"
        ordering = ["-id"]

    def save(self, *args, **kwargs):
        self.code = (self.code or "").strip().upper()
        super().save(*args, **kwargs)

    def benefit_text(self):
        """Mô tả ngắn mức giảm để hiển thị cho khách, ví dụ "Giảm 10% (tối đa 50.000đ)"."""
        if self.kind == self.Kind.PERCENT:
            text = f"Giảm {self.value}%"
            if self.max_discount:
                text += f" (tối đa {_money(self.max_discount)})"
            return text
        return f"Giảm {_money(self.value)}"

    def is_listable(self, now=None):
        """Mã còn hiệu lực để gợi ý cho khách (chưa xét mức đơn tối thiểu)."""
        now = now or timezone.now()
        if not self.is_active:
            return False
        if self.starts_at and now < self.starts_at:
            return False
        if self.ends_at and now > self.ends_at:
            return False
        if self.usage_limit is not None and self.used_count >= self.usage_limit:
            return False
        return True

    def apply_to(self, subtotal, now=None):
        """Trả về (số tiền giảm, thông báo lỗi). Lỗi là None nếu mã dùng được."""
        now = now or timezone.now()
        subtotal = int(subtotal)
        if not self.is_active:
            return 0, "Mã giảm giá không còn hiệu lực."
        if self.starts_at and now < self.starts_at:
            return 0, "Mã giảm giá chưa đến thời gian áp dụng."
        if self.ends_at and now > self.ends_at:
            return 0, "Mã giảm giá đã hết hạn."
        if self.usage_limit is not None and self.used_count >= self.usage_limit:
            return 0, "Mã giảm giá đã hết lượt sử dụng."
        if subtotal < self.min_order:
            return 0, f"Mã chỉ áp dụng cho đơn từ {_money(self.min_order)}."

        if self.kind == self.Kind.PERCENT:
            discount = subtotal * self.value // 100
            if self.max_discount:
                discount = min(discount, self.max_discount)
        else:
            discount = self.value
        return min(discount, subtotal), None

    def __str__(self):
        return self.code


def custom_image_path(instance, filename):
    """Đặt tên ảnh mẫu ngẫu nhiên để không trùng tên và khó đoán đường dẫn."""
    ext = os.path.splitext(filename)[1].lower()[:10]
    return f"custom_requests/{timezone.now():%Y/%m}/{uuid.uuid4().hex}{ext}"


class CustomRequest(models.Model):
    """Yêu cầu đặt bánh VIP (đặc quyền khách VIP 3 trở lên)."""

    class Status(models.TextChoices):
        NEW = "new", "Mới gửi"
        REVIEWING = "reviewing", "Đang tư vấn"
        QUOTED = "quoted", "Đã báo giá"
        ACCEPTED = "accepted", "Khách đồng ý"
        DONE = "done", "Hoàn thành"
        REJECTED = "rejected", "Từ chối"

    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
                             related_name="custom_requests", verbose_name="Khách hàng")
    vip_level = models.PositiveSmallIntegerField("Hạng VIP lúc gửi", default=0)
    occasion = models.CharField("Dịp / mục đích", max_length=100)
    category = models.ForeignKey("products.Category", on_delete=models.SET_NULL, null=True, blank=True,
                                 related_name="+", verbose_name="Loại bánh")
    servings = models.PositiveSmallIntegerField("Số người ăn", default=4)
    needed_date = models.DateField("Ngày cần nhận")
    budget = models.PositiveIntegerField("Ngân sách dự kiến (VNĐ)", null=True, blank=True)
    flavors = models.TextField("Hương vị và nguyên liệu mong muốn")
    allergies = models.CharField("Dị ứng / kiêng", max_length=200, blank=True)
    message_text = models.CharField("Chữ viết trên bánh", max_length=100, blank=True)
    design_notes = models.TextField("Kiểu dáng, màu sắc, trang trí", blank=True)
    contact_phone = models.CharField("Số điện thoại liên hệ", max_length=20)
    status = models.CharField("Trạng thái", max_length=10, choices=Status.choices, default=Status.NEW)
    quote_price = models.PositiveIntegerField("Giá báo cho khách (VNĐ)", null=True, blank=True)
    shop_reply = models.TextField("Phản hồi của cửa hàng (khách sẽ thấy)", blank=True)
    created_at = models.DateTimeField("Ngày gửi", auto_now_add=True)
    updated_at = models.DateTimeField("Cập nhật", auto_now=True)

    class Meta:
        verbose_name = "yêu cầu đặt bánh"
        verbose_name_plural = "Đặt bánh theo yêu cầu VIP"
        ordering = ["-created_at"]

    def __str__(self):
        return f"#{self.pk} {self.occasion}"


class CustomRequestImage(models.Model):
    """Ảnh mẫu khách gửi kèm yêu cầu đặt bánh (tối đa 3 ảnh mỗi yêu cầu)."""

    request = models.ForeignKey(CustomRequest, on_delete=models.CASCADE,
                                related_name="images", verbose_name="Yêu cầu")
    image = models.ImageField("Ảnh mẫu", upload_to=custom_image_path)
    created_at = models.DateTimeField("Ngày tải lên", auto_now_add=True)

    class Meta:
        ordering = ["id"]
        verbose_name = "ảnh mẫu"
        verbose_name_plural = "Ảnh mẫu"

    def __str__(self):
        return f"Ảnh #{self.pk} của yêu cầu #{self.request_id}"
