import django.db.models.deletion
from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('products', '0006_wishlist'),
    ]

    operations = [
        migrations.AddField(
            model_name='product',
            name='shapes',
            field=models.CharField(blank=True, help_text='Tròn hoặc Vuông. Để trống nếu bánh có hình cố định.', max_length=120, verbose_name='Hình dạng cho khách chọn'),
        ),
        migrations.CreateModel(
            name='ProductSize',
            fields=[
                ('id', models.AutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('size_cm', models.PositiveSmallIntegerField(verbose_name='Cỡ (cm)')),
                ('price', models.DecimalField(decimal_places=0, max_digits=10, verbose_name='Giá của cỡ này (VNĐ)')),
                ('product', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, related_name='sizes', to='products.product', verbose_name='Sản phẩm')),
            ],
            options={
                'verbose_name': 'Cỡ bánh',
                'verbose_name_plural': 'Cỡ bánh',
                'ordering': ['size_cm'],
                'constraints': [models.UniqueConstraint(fields=('product', 'size_cm'), name='unique_size_per_product')],
            },
        ),
    ]
