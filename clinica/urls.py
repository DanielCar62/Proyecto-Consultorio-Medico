# clinica/urls.py
from django.urls import path
from django.contrib.auth import views as auth_views
from . import views

urlpatterns = [
    path('login/', auth_views.LoginView.as_view(template_name='login.html'), name='login'),
    path('logout/', auth_views.LogoutView.as_view(), name='logout'),
    path('', views.inicio, name='inicio'),
    path('pacientes/nuevo/', views.registrar_paciente, name='registrar_paciente'),
    path('citas/nueva/', views.agendar_cita, name='agendar_cita'),
    path('historial/nuevo/<int:paciente_id>/', views.crear_historial, name='crear_historial'),
    path('agenda/', views.agenda, name='agenda'),
    path('agendar-cita/', views.agendar_cita, name='agendar_cita'),
    path('cancelar-cita/<int:id_cita>/', views.cancelar_cita, name='cancelar_cita'),
    path('panel-medico/', views.panel_medico, name='panel_medico'),
    path('historial/', views.historial_clinico, name='historial_clinico'),
    path('expediente/<int:paciente_id>/', views.ver_expediente, name='ver_expediente'),
    path('registrar-paciente/', views.registrar_paciente, name='registrar_paciente'),
    path('finalizar-cita/<int:cita_id>/', views.finalizar_cita, name='finalizar_cita'),
    path('receta_pdf/<int:historial_id>/', views.descargar_receta_pdf, name='receta_pdf'),
    path('eliminar_paciente/<int:paciente_id>/', views.eliminar_paciente, name='eliminar_paciente'),
]