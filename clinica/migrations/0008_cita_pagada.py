

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('clinica', '0007_cita_atendida'),
    ]

    operations = [
        migrations.AddField(
            model_name='cita',
            name='pagada',
            field=models.BooleanField(default=False),
        ),
    ]
