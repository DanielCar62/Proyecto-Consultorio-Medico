

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('clinica', '0008_cita_pagada'),
    ]

    operations = [
        migrations.AddField(
            model_name='cita',
            name='en_consulta',
            field=models.BooleanField(default=False),
        ),
    ]
