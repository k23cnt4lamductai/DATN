from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('orders', '0006_coupon_is_public'),
    ]

    operations = [
        migrations.AddField(
            model_name='orderitem',
            name='options',
            field=models.CharField(blank=True, default='', max_length=100, verbose_name='Hình dạng / cỡ'),
        ),
    ]
