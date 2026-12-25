from django import forms

from .constants import SHAPES
from .models import Product


class DiscountForm(forms.Form): # UC15 - Biểu mẫu tăng hoặc giảm giá sản phẩm hàng loạt
    direction = forms.ChoiceField(
        label="Kiểu thay đổi", initial="down", widget=forms.RadioSelect,
        choices=[("down", "Giảm giá"), ("up", "Tăng giá")],
    ) 
    percent = forms.IntegerField(label="Phần trăm (%)", min_value=1, max_value=90, initial=10) # Kiểm tra phần trăm thay đổi giá từ 1% đến 90%
    round_to = forms.ChoiceField(
        label="Làm tròn giá mới", initial="1000",
        choices=[("0", "Không làm tròn"), ("500", "Làm tròn đến 500đ"), ("1000", "Làm tròn đến 1.000đ")],
    )

# UC15 - Biểu mẫu nhập thêm hàng và kiểm tra số lượng nhập
class RestockForm(forms.Form):
    quantity = forms.IntegerField(label="Số lượng nhập thêm", min_value=1, max_value=100000, initial=10)


class ProductAdminForm(forms.ModelForm): # Biểu mẫu nhập liệu thêm và sửa sản phẩm
    """Hình dạng chọn bằng ô tick (Tròn / Vuông), lưu vào cột shapes dạng "Tròn, Vuông"."""


# UC15 - Cho phép chọn nhiều hình dạng bánh bằng checkbox
    shapes = forms.MultipleChoiceField(
        label="Hình dạng cho khách chọn", required=False,
        choices=[(s, s) for s in SHAPES], widget=forms.CheckboxSelectMultiple,
        help_text="Không tick ô nào nếu bánh có hình cố định.",
    )

# UC15 - Liên kết biểu mẫu với Model Product
    class Meta:
        model = Product
        fields = "__all__"

# UC15 - Hiển thị lại các hình dạng đã lưu khi chỉnh sửa sản phẩm
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.initial["shapes"] = self.instance.shape_list


    def clean_shapes(self): # Xử lý dữ liệu hình dạng bánh
        return ", ".join(self.cleaned_data["shapes"])
