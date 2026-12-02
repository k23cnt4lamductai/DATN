import re
from datetime import timedelta

from django import forms
from django.utils import timezone

from .models import CustomRequest, Order


class CheckoutForm(forms.ModelForm):
    class Meta:
        model = Order
        fields = ["full_name", "phone", "email", "address",
                  "delivery_date", "payment_method", "note"]
        widgets = {
            "full_name": forms.TextInput(attrs={"placeholder": "Nguyễn Văn A"}),
            "phone": forms.TextInput(attrs={"placeholder": "0912345678", "inputmode": "tel"}),
            "email": forms.EmailInput(attrs={"placeholder": "Không bắt buộc"}),
            "address": forms.TextInput(attrs={"placeholder": "Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành"}),
            "delivery_date": forms.DateInput(attrs={"type": "date"}),
            "payment_method": forms.RadioSelect,
            "note": forms.Textarea(attrs={"rows": 3, "placeholder": "Ví dụ: ghi chữ lên bánh, giờ muốn nhận..."}),
        }

    def clean_phone(self):
        phone = re.sub(r"[\s.\-]", "", self.cleaned_data["phone"])
        if not re.fullmatch(r"(0|\+84)\d{9,10}", phone):
            raise forms.ValidationError("Số điện thoại không hợp lệ (ví dụ: 0912345678).")
        return phone

    def clean_delivery_date(self):
        day = self.cleaned_data.get("delivery_date")
        if day and day < timezone.localdate():
            raise forms.ValidationError("Ngày nhận không được ở trong quá khứ.")
        return day


class CustomRequestForm(forms.ModelForm):
    """Form đặt bánh theo yêu cầu VIP (khách VIP 3+)."""

    class Meta:
        model = CustomRequest
        fields = ["occasion", "category", "servings", "needed_date", "budget", "flavors",
                  "allergies", "message_text", "design_notes", "contact_phone"]
        widgets = {
            "occasion": forms.TextInput(attrs={"placeholder": "Sinh nhật, kỷ niệm, quà tặng..."}),
            "servings": forms.NumberInput(attrs={"min": 1, "max": 100}),
            "needed_date": forms.DateInput(attrs={"type": "date"}, format="%Y-%m-%d"),
            "budget": forms.NumberInput(attrs={"min": 0, "step": 10000, "placeholder": "Ví dụ: 500000"}),
            "flavors": forms.Textarea(attrs={"rows": 3, "placeholder": "Ví dụ: cốt vani, kem phô mai, nhân dâu tươi, ít ngọt..."}),
            "allergies": forms.TextInput(attrs={"placeholder": "Ví dụ: dị ứng hạt, không dùng rượu..."}),
            "message_text": forms.TextInput(attrs={"placeholder": "Ví dụ: Happy Birthday Mai"}),
            "design_notes": forms.Textarea(attrs={"rows": 3, "placeholder": "Màu chủ đạo, hình trang trí, mẫu bạn thích..."}),
            "contact_phone": forms.TextInput(attrs={"placeholder": "0912345678"}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields["category"].empty_label = "— Chưa chọn —"

    def clean_needed_date(self):
        day = self.cleaned_data["needed_date"]
        if day < timezone.localdate() + timedelta(days=2):
            raise forms.ValidationError("Vui lòng chọn ngày nhận sau ít nhất 2 ngày để cửa hàng kịp chuẩn bị.")
        return day

    def clean_contact_phone(self):
        phone = re.sub(r"[\s.\-]", "", self.cleaned_data["contact_phone"])
        if not re.fullmatch(r"(0|\+84)\d{9,10}", phone):
            raise forms.ValidationError("Số điện thoại không hợp lệ (ví dụ: 0912345678).")
        return phone
