
from django.db import models
from django.contrib.auth.models import User

class Paciente(models.Model):
    nombre_completo = models.CharField(max_length=50)
    correo = models.EmailField(max_length=50, null=True, blank=True)
    telefono = models.CharField(max_length=10, null=True, blank=True)
    fecha_nacimiento = models.DateField()
    contacto_emergencia = models.CharField(max_length=100)
    
    def __str__(self):
        return self.nombre_completo

class Cita(models.Model):
    paciente = models.ForeignKey(Paciente, on_delete=models.CASCADE)
    fecha = models.DateField(null=True, blank=True)
    hora = models.TimeField(null=True, blank=True)
    atendida = models.BooleanField(default=False)
    pagada = models.BooleanField(default=False)
    en_consulta = models.BooleanField(default=False)

    def __str__(self):
        return f"Cita: {self.nombre_paciente} - {self.fecha} a las {self.hora}"

class Historial(models.Model):
    paciente = models.ForeignKey(Paciente, on_delete=models.CASCADE)
    fecha_consulta = models.DateField(auto_now_add=True)
    peso = models.CharField(max_length=10, null=True, blank=True)
    altura = models.CharField(max_length=10, null=True, blank=True)             
    presion_arterial = models.CharField(max_length=10, null=True, blank=True)
    temperatura = models.CharField(max_length=10, null=True, blank=True)            
    frecuencia_cardiaca = models.CharField(max_length=10, null=True, blank=True)   
    alergias = models.TextField(null=True, blank=True)                             
    sintomas = models.TextField()
    diagnostico = models.TextField()
    tratamiento = models.TextField()

    def __str__(self):
        return f"Consulta de {self.paciente.nombre_completo} - {self.fecha_consulta}"

class Receta(models.Model):
    historial = models.ForeignKey(Historial, on_delete=models.CASCADE)
    medicamentos = models.TextField()