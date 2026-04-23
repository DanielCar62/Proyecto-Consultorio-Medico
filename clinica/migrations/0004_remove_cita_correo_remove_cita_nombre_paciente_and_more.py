

import django.db.models.deletion
from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('clinica', '0003_historial_alter_receta_historial_and_more'),
    ]

    operations = [
        migrations.RemoveField(
            model_name='cita',
            name='correo',
        ),
        migrations.RemoveField(
            model_name='cita',
            name='nombre_paciente',
        ),
        migrations.RemoveField(
            model_name='cita',
            name='telefono',
        ),
        migrations.AddField(
            model_name='cita',
            name='paciente',
            field=models.ForeignKey(default=1, on_delete=django.db.models.deletion.CASCADE, to='clinica.paciente'),
            preserve_default=False,
        ),
    ]
