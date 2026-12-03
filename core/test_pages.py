from django.test import TestCase


class NotFoundPageTests(TestCase):
    def test_trang_404_tuy_chinh(self):
        r = self.client.get("/duong-dan-khong-ton-tai/")
        self.assertEqual(r.status_code, 404)
        self.assertTemplateUsed(r, "404.html")
        self.assertContains(r, "Về trang chủ", status_code=404)
