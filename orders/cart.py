from products.models import Product

CART_SESSION_KEY = "cart" #Khai báo khóa Session 


def line_key(product_id, size_id=None, shape=""): # Tạo mã dòng giỏ hàng 
    """Mã dòng giỏ hàng. Cùng 1 bánh nhưng khác hình dạng / cỡ là 2 dòng riêng.
    Bánh không có tùy chọn thì mã chỉ là id sản phẩm (giống giỏ hàng cũ)."""
    if not size_id and not shape:
        return str(product_id)
    return f"{product_id}|{size_id or ''}|{shape}"


def _parse(key):
    pid, size_id, shape = (key.split("|", 2) + ["", ""])[:3]
    return int(pid), (int(size_id) if size_id else None), shape


class Cart: # Lớp chính 
    """Giỏ hàng lưu trong session: {"<mã dòng>": số lượng}."""

    def __init__(self, request):
        self.session = request.session
        self.data = self.session.setdefault(CART_SESSION_KEY, {})

    def _save(self):
        self.session.modified = True

    def quantity_of(self, key):
        return self.data.get(key, 0)

    def product_quantity(self, product_id, exclude_key=None):  # Tính tổng số lượng cùng một sản phẩm
        """Tổng số bánh cùng sản phẩm trong giỏ (mọi hình dạng / cỡ) - tồn kho tính chung cho cả sản phẩm."""
        return sum(
            qty for key, qty in self.data.items()
            if key != exclude_key and _parse(key)[0] == int(product_id)
        )

    def set_quantity(self, key, quantity):
        """Đặt số lượng; <= 0 thì xóa khỏi giỏ."""
        if quantity <= 0:
            self.data.pop(key, None)
        else:
            self.data[key] = int(quantity)
        self._save()

    def remove(self, key): # xóa 1 sp 
        self.data.pop(key, None)
        self._save()

    def clear(self): # xóa full 
        self.session.pop(CART_SESSION_KEY, None)
        self._save()

    def __len__(self): # tổng số bánh trong giỏ 
        """Tổng số bánh trong giỏ."""
        return sum(self.data.values())

    def __iter__(self):
        """Duyệt từng dòng: product, quantity, price (đơn giá), subtotal, key, options (giá lấy mới nhất từ CSDL)."""
        parsed = {}
        for key in list(self.data):
            try:
                parsed[key] = _parse(key)
            except ValueError:   # mã hỏng
                self.data.pop(key)
                self._save()
        ids = {pid for pid, _, _ in parsed.values()}
        products = {
            p.id: p
            for p in Product.objects.filter(id__in=ids, is_available=True)
            .select_related("category").prefetch_related("sizes")
        }

        rows = []
        for key, (pid, size_id, shape) in parsed.items():
            product = products.get(pid)
            size = next((s for s in product.sizes.all() if s.id == size_id), None) if product else None
            # Bỏ dòng khi bánh bị gỡ / ngừng bán, hoặc cỡ / hình dạng không còn hợp lệ
            valid = (
                product is not None
                and bool(size_id) == bool(product.sizes.all()) and (size is not None or not size_id)
                and (shape in product.shape_list if shape else not product.shape_list)
            )
            if not valid:
                self.data.pop(key, None)
                self._save()
                continue
            price = size.price if size else product.price
            quantity = self.data[key]
            rows.append({
                "key": key,
                "product": product,
                "quantity": quantity,
                "price": price,
                "subtotal": price * quantity,
                "options": " · ".join(x for x in (shape, size.label if size else "") if x),
            })
        yield from rows
