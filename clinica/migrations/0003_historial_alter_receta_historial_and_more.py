

import django.db.models.deletion
from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('clinica', '0002_remove_cita_estado_remove_cita_medico_and_more'),
    ]

    operations = [
        migrations.CreateModel(
            name='Historial',
            fields=[
                ('id', models.BigAutoField(auto_created=True, primary_key=True, serialize=False, verbose_name='ID')),
                ('fecha_consulta', models.DateField(auto_now_add=True)),
                ('peso', models.CharField(blank=True, max_length=10, null=True)),
                ('presion_arterial', models.CharField(blank=True, max_length=20, null=True)),
                ('sintomas', models.TextField()),
                ('diagnostico', models.TextField()),
                ('tratamiento', models.TextField()),
                ('paciente', models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to='clinica.paciente')),
            ],
        ),
        migrations.AlterField(
            model_name='receta',
            name='historial',
            field=models.ForeignKey(on_delete=django.db.models.deletion.CASCADE, to='clinica.historial'),
        ),
        migrations.DeleteModel(
            name='HistorialClinico',
        ),
    ]
