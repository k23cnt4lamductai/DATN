from django.urls import path

from . import views

app_name = "orders"

urlpatterns = [ # Định tuyến các chức năng quản lý giỏ hàng
    path("gio-hang/", views.cart_detail, name="cart"),
    path("gio-hang/them/<int:product_id>/", views.cart_add, name="cart_add"),
    path("gio-hang/cap-nhat/", views.cart_update, name="cart_update"),
    path("gio-hang/xoa/", views.cart_remove, name="cart_remove"),
    path("ma-giam-gia/ap-dung/", views.coupon_apply, name="coupon_apply"),
    path("ma-giam-gia/bo/", views.coupon_remove, name="coupon_remove"),
    path("dat-hang/", views.checkout, name="checkout"),
    path("dat-banh-theo-yeu-cau/", views.custom_request, name="custom_request"),
    path("dat-hang/thanh-cong/", views.order_success, name="success"),
]
