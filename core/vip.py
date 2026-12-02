"""Hạng VIP 1-5: tính theo tổng chi tiêu (không tính đơn đã hủy), quyền lợi tăng dần.

Quy tắc:
  * Chi tiêu đủ 1 / 2 / 3 / 4 / 5 triệu thì đạt VIP 1 / 2 / 3 / 4 / 5.
  * Hạng có hiệu lực 30 ngày kể từ lần mua gần nhất. Cứ mỗi 30 ngày không mua thêm thì bị hạ 1 bậc
    (hạ dần đến hết hạng). Khi mua lại, hạng được tính lại theo tổng chi tiêu.

Muốn đổi mức chi tiêu hoặc ưu đãi, sửa bảng TIERS; muốn đổi thời hạn, sửa PERIOD_DAYS.
  min_spent    : chi tiêu tối thiểu (VNĐ) để đạt hạng
  discount     : % giảm tự động cho mọi đơn hàng
  custom_quota : số yêu cầu "đặt bánh theo yêu cầu VIP" được gửi mỗi tháng (0 = chưa được dùng)
"""
from datetime import timedelta

PERIOD_DAYS = 30              # thời hạn hạng VIP: không mua thêm trong khoảng này thì hạ 1 bậc

TIERS = [
    {"level": 1, "name": "VIP 1", "min_spent": 1_000_000, "discount": 2, "custom_quota": 0,
     "perks": ["Giảm 2% cho mọi đơn hàng", "Tích lũy và lên hạng tự động"]},
    {"level": 2, "name": "VIP 2", "min_spent": 2_000_000, "discount": 4, "custom_quota": 0,
     "perks": ["Giảm 4% cho mọi đơn hàng", "Ưu tiên xác nhận đơn"]},
    {"level": 3, "name": "VIP 3", "min_spent": 3_000_000, "discount": 6, "custom_quota": 1,
     "perks": ["Giảm 6% cho mọi đơn hàng",
               "Đặt bánh theo yêu cầu VIP: 1 lượt mỗi tháng",
               "Được tư vấn riêng về hương vị và nguyên liệu"]},
    {"level": 4, "name": "VIP 4", "min_spent": 4_000_000, "discount": 8, "custom_quota": 2,
     "perks": ["Giảm 8% cho mọi đơn hàng",
               "Đặt bánh theo yêu cầu VIP: 2 lượt mỗi tháng",
               "Tặng quà nhỏ kèm đơn bánh sinh nhật"]},
    {"level": 5, "name": "VIP 5", "min_spent": 5_000_000, "discount": 10, "custom_quota": 4,
     "perks": ["Giảm 10% cho mọi đơn hàng",
               "Đặt bánh theo yêu cầu VIP: 4 lượt mỗi tháng",
               "Ưu tiên làm bánh và đường dây hỗ trợ riêng"]},
]
BY_LEVEL = {t["level"]: t for t in TIERS}
CUSTOM_MIN_LEVEL = 3          # từ hạng này được đặt bánh theo yêu cầu VIP


def tier_for_spent(spent):
    """Hạng theo tổng chi tiêu (chưa tính việc hạ bậc do lâu không mua)."""
    level = 0
    for tier in TIERS:
        if int(spent or 0) >= tier["min_spent"]:
            level = tier["level"]
    return level


def info_for_spent(spent, last_order=None, now=None):
    """Thông tin hạng VIP từ tổng chi tiêu và thời điểm mua hàng gần nhất."""
    from django.utils import timezone
    now = now or timezone.now()
    spent = int(spent or 0)
    earned = tier_for_spent(spent)

    drops = 0
    idle_days = 0
    if last_order is not None:
        idle_days = max((now - last_order).days, 0)
        if earned:
            drops = min(idle_days // PERIOD_DAYS, earned)
    level = earned - drops

    # hạng hiện tại sẽ bị hạ 1 bậc vào thời điểm này nếu khách không mua thêm
    next_drop_at = None
    days_left = None
    if level > 0 and last_order is not None:
        next_drop_at = last_order + timedelta(days=PERIOD_DAYS * (drops + 1))
        days_left = max((next_drop_at - now).days, 0)

    current = BY_LEVEL.get(level)
    # thanh tiến độ tính theo tổng chi tiêu so với hạng đã đạt được
    base = BY_LEVEL.get(earned)
    nxt = BY_LEVEL.get(earned + 1)
    floor = base["min_spent"] if base else 0
    if nxt:
        progress = min(100, max(0, round((spent - floor) * 100 / (nxt["min_spent"] - floor))))
        remaining = max(nxt["min_spent"] - spent, 0)
    else:
        progress, remaining = 100, 0

    return {
        "level": level, "tier": current, "earned": earned, "drops": drops, "idle_days": idle_days,
        "next": nxt, "spent": spent, "progress": progress, "remaining": remaining,
        "next_drop_at": next_drop_at, "days_left": days_left, "drop_to": max(level - 1, 0),
        "discount": current["discount"] if current else 0,
        "custom_quota": current["custom_quota"] if current else 0,
        "can_custom": level >= CUSTOM_MIN_LEVEL,
    }


def spent_and_last(user, exclude_order_id=None):
    """(Tổng tiền các đơn chưa hủy, thời điểm của đơn chưa hủy gần nhất) của khách."""
    if not user or not user.is_authenticated:
        return 0, None
    from django.db.models import Max, Sum
    from orders.models import Order
    qs = Order.objects.filter(user=user).exclude(status=Order.Status.CANCELLED)
    if exclude_order_id:
        qs = qs.exclude(pk=exclude_order_id)
    agg = qs.aggregate(s=Sum("total"), last=Max("created_at"))
    return int(agg["s"] or 0), agg["last"]


def spent_by(user):
    return spent_and_last(user)[0]


def vip_info(user, exclude_order_id=None):
    """Hạng VIP hiệu lực của khách. exclude_order_id: bỏ qua đơn đang tạo để giá hiển thị và giá tính khớp nhau."""
    spent, last = spent_and_last(user, exclude_order_id)
    return info_for_spent(spent, last)


def custom_used_this_month(user):
    """Số yêu cầu đặt bánh VIP đã gửi trong tháng này (không tính yêu cầu bị từ chối)."""
    from django.utils import timezone
    from orders.models import CustomRequest
    start = timezone.localtime().replace(day=1, hour=0, minute=0, second=0, microsecond=0)
    return (CustomRequest.objects.filter(user=user, created_at__gte=start)
            .exclude(status=CustomRequest.Status.REJECTED).count())
