

from django.db import migrations, models


class Migration(migrations.Migration):

    dependencies = [
        ('clinica', '0009_cita_en_consulta'),
    ]

    operations = [
        migrations.AddField(
            model_name='historial',
            name='alergias',
            field=models.TextField(blank=True, null=True),
        ),
        migrations.AddField(
            model_name='historial',
            name='altura',
            field=models.CharField(blank=True, max_length=20, null=True),
        ),
        migrations.AddField(
            model_name='historial',
            name='frecuencia_cardiaca',
            field=models.CharField(blank=True, max_length=20, null=True),
        ),
        migrations.AddField(
            model_name='historial',
            name='temperatura',
            field=models.CharField(blank=True, max_length=20, null=True),
        ),
        migrations.AlterField(
            model_name='historial',
            name='peso',
            field=models.CharField(blank=True, max_length=20, null=True),
        ),
    ]
