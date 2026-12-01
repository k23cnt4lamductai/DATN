"""Nâng một số tài khoản demo lên các hạng VIP khác nhau và tạo vài yêu cầu bánh theo sở thích mẫu.

Chạy:  python manage.py seed_vip
Chạy lại nhiều lần không bị trùng (chỉ bù thêm chi tiêu nếu tài khoản chưa đạt hạng mục tiêu).

Demo việc hạ bậc VIP khi lâu không mua hàng:
  python manage.py seed_vip --expire khach03            lùi ngày các đơn của khach03 đi 35 ngày -> hạ 1 bậc
  python manage.py seed_vip --expire khach03 --days 70  lùi 70 ngày -> hạ 2 bậc
  python manage.py seed_vip --restore khach03           đơn gần nhất của khach03 về hôm nay -> khôi phục hạng
"""
import random
from datetime import timedelta

from django.contrib.auth import get_user_model
from django.core.management.base import BaseCommand
from django.db.models import F
from django.utils import timezone

from accounts.models import Profile
from core.vip import BY_LEVEL, spent_by, vip_info
from orders.models import CustomRequest, Order, OrderItem
from products.models import Category, Product

DEMO_PASSWORD = "Taibakery@123"

SAMPLES = [
    dict(occasion="Sinh nhật bé 5 tuổi", servings=12, budget=800000,
         flavors="Cốt vani, kem tươi ít ngọt, nhân dâu tươi và bắp cải tím tạo màu tự nhiên",
         allergies="Bé dị ứng hạt", message_text="Happy Birthday Bống",
         design_notes="Chủ đề khủng long xanh lá, thêm vài chú khủng long nhỏ bằng fondant",
         status=CustomRequest.Status.QUOTED, quote_price=780000,
         shop_reply="Tiệm có thể làm đúng mẫu bạn mô tả, không dùng hạt và dùng màu thực phẩm tự nhiên. Giá đã gồm hộp và nến."),
    dict(occasion="Kỷ niệm 3 năm ngày cưới", servings=6, budget=600000,
         flavors="Cốt socola đậm, kem phô mai, nhân cherry, phủ ganache",
         allergies="", message_text="3 năm yêu thương",
         design_notes="Phong cách tối giản, màu đỏ rượu và vàng, vài bông hoa ăn được",
         status=CustomRequest.Status.REVIEWING, quote_price=None,
         shop_reply="Tiệm đang chuẩn bị mẫu phác thảo và sẽ gọi cho bạn trong hôm nay."),
    dict(occasion="Tiệc công ty cuối năm", servings=30, budget=2000000,
         flavors="Ba tầng: vani, trà xanh, socola; kem bơ mịn; nhân trái cây theo mùa",
         allergies="Một vài khách ăn chay", message_text="Cảm ơn 2026",
         design_notes="Màu thương hiệu xanh dương, có logo công ty in trên bánh",
         status=CustomRequest.Status.NEW, quote_price=None, shop_reply=""),
]


class Command(BaseCommand):
    help = "Tạo tài khoản VIP 1-5 và yêu cầu bánh theo sở thích mẫu để demo"

    def add_arguments(self, parser):
        parser.add_argument("--expire", metavar="USERNAME", help="Lùi ngày các đơn của tài khoản này để demo hạ bậc VIP")
        parser.add_argument("--days", type=int, default=35, help="Số ngày lùi (mặc định 35)")
        parser.add_argument("--restore", metavar="USERNAME", help="Đưa đơn gần nhất của tài khoản về hôm nay để khôi phục hạng")

    def handle(self, *args, **options):
        User = get_user_model()
        if options["expire"] or options["restore"]:
            return self.adjust_dates(User, options)
        rng = random.Random(11)
        products = list(Product.objects.filter(is_available=True))
        if not products:
            self.stderr.write("Chưa có sản phẩm. Hãy chạy seed_data / seed_more trước.")
            return

        pool = list(User.objects.filter(is_staff=False, is_superuser=False, username__startswith="khach").order_by("username"))
        for u in User.objects.filter(is_staff=False, is_superuser=False).order_by("pk"):
            if u not in pool:
                pool.append(u)
        pool = pool[:5]

        now = timezone.now()
        for level, user in enumerate(pool, start=1):
            target = BY_LEVEL[level]["min_spent"]
            gap = target - spent_by(user) + 20_000
            if gap > 0:
                profile, _ = Profile.objects.get_or_create(user=user)
                total, lines = 0, []
                while total < gap:
                    p = rng.choice(products)
                    qty = rng.randint(1, 3)
                    lines.append((p, qty))
                    total += int(p.price) * qty
                when = now - timedelta(days=rng.randint(1, 10))
                order = Order.objects.create(
                    user=user, full_name=user.get_full_name() or user.get_username(),
                    phone=profile.phone or "0912345678", email=user.email,
                    address=profile.address or "Hà Nội", delivery_date=when.date(),
                    payment_method=Order.PaymentMethod.BANK, status=Order.Status.COMPLETED,
                    total=total, is_paid=True,
                )
                Order.objects.filter(pk=order.pk).update(created_at=when)
                for p, qty in lines:
                    OrderItem.objects.create(order=order, product=p, product_name=p.name, price=p.price, quantity=qty)
            user.set_password(DEMO_PASSWORD)
            user.save(update_fields=["password"])

        # Yêu cầu bánh theo sở thích mẫu cho các tài khoản đạt VIP 3 trở lên
        categories = list(Category.objects.all())
        vip3_plus = [u for u in pool if vip_info(u)["can_custom"]]
        made = 0
        for user, sample in zip(vip3_plus, SAMPLES):
            if CustomRequest.objects.filter(user=user).exists():
                continue
            profile, _ = Profile.objects.get_or_create(user=user)
            req = CustomRequest.objects.create(
                user=user, vip_level=vip_info(user)["level"], category=categories[0] if categories else None,
                needed_date=(now + timedelta(days=rng.randint(4, 14))).date(),
                contact_phone=profile.phone or "0912345678", **sample)
            CustomRequest.objects.filter(pk=req.pk).update(created_at=now - timedelta(days=rng.randint(0, 5)))
            made += 1

        self.stdout.write(self.style.SUCCESS(f"Xong. Đã nâng hạng cho {len(pool)} tài khoản, tạo {made} yêu cầu bánh theo sở thích."))
        self.stdout.write("\nTÀI KHOẢN VIP ĐỂ ĐĂNG NHẬP THỬ (mật khẩu: %s)" % DEMO_PASSWORD)
        self.stdout.write("%-16s %-6s %-16s %s" % ("Tên đăng nhập", "Hạng", "Chi tiêu", "Được đặt bánh theo sở thích"))
        for user in pool:
            info = vip_info(user)
            self.stdout.write("%-16s VIP %-2s %-16s %s" % (
                user.get_username(), info["level"], f"{info['spent']:,}đ".replace(",", "."),
                "Có" if info["can_custom"] else "Chưa (từ VIP 3)"))

    def adjust_dates(self, User, options):
        username = options["expire"] or options["restore"]
        user = User.objects.filter(username=username).first()
        if user is None:
            self.stderr.write(f"Không tìm thấy tài khoản '{username}'.")
            return
        orders = Order.objects.filter(user=user)
        if options["expire"]:
            days = options["days"]
            orders.update(created_at=F("created_at") - timedelta(days=days))
            self.stdout.write(f"Đã lùi các đơn của {username} đi {days} ngày.")
        else:
            latest = orders.exclude(status=Order.Status.CANCELLED).order_by("-created_at").first()
            if latest:
                Order.objects.filter(pk=latest.pk).update(created_at=timezone.now())
            self.stdout.write(f"Đã đưa đơn gần nhất của {username} về hôm nay.")
        info = vip_info(user)
        self.stdout.write(
            f"{username}: theo chi tiêu đạt VIP {info['earned']}, hiện tại VIP {info['level']} "
            f"(đã {info['idle_days']} ngày chưa mua, hạ {info['drops']} bậc).")
