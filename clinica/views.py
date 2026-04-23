from django.shortcuts import render
from django.shortcuts import render, redirect
from django.contrib.auth.decorators import login_required
from .models import Paciente, Cita, Historial
from django.contrib.auth.models import User
from django.contrib import messages
from datetime import date, datetime
from django.db import IntegrityError
from django.utils import timezone
from django.http import HttpResponse
from django.template.loader import get_template
from xhtml2pdf import pisa
from .models import Historial
from django.shortcuts import get_object_or_404

@login_required(login_url='/login/')
def inicio(request):
    usuario_actual = request.user
    es_recepcionista = usuario_actual.groups.filter(name='Recepcionista').exists()
    es_medico = usuario_actual.groups.filter(name='Medico').exists() 
    
    if es_recepcionista:
        return redirect('agenda')
        
    elif es_medico:
        return redirect('panel_medico') 
        
    else:
        query = request.GET.get('q') 

        if query:
            pacientes = Paciente.objects.filter(correo__icontains=query) | Paciente.objects.filter(nombre_completo__icontains=query)
        
        else:
            pacientes = Paciente.objects.all()
        
        contexto = {
            'pacientes': pacientes
        }

        if request.user.is_superuser:
            hoy = date.today()
            contexto['total_pacientes'] = Paciente.objects.count()
            contexto['citas_hoy'] = Cita.objects.filter(fecha=hoy).count()
            contexto['citas_atendidas'] = Cita.objects.filter(fecha=hoy, atendida=True).count()
            contexto['total_consultas'] = Historial.objects.count()

        return render(request, 'inicio.html', contexto)
    
@login_required
def crear_historial(request, paciente_id):
    es_medico = request.user.groups.filter(name='Medico').exists()
    es_admin = request.user.is_superuser
    
    if es_medico == False and es_admin == False:
        messages.error(request, "¡Alto ahí! Esta zona es exclusiva para los médicos.")

        if request.user.groups.filter(name='Recepcionista').exists():
            return redirect('agenda')
        
        else:
            return redirect('inicio')

    paciente_actual = get_object_or_404(Paciente, id=paciente_id)
    consultas_previas = Historial.objects.filter(paciente=paciente_actual).order_by('-fecha_consulta', '-id')
    cita_pendiente = Cita.objects.filter(paciente=paciente_actual, fecha=date.today(), atendida=False).first()
    
    if cita_pendiente and cita_pendiente.en_consulta == False:
        cita_pendiente.en_consulta = True
        cita_pendiente.save()

    if request.method == 'POST':
        v_peso = request.POST.get('peso')
        v_altura = request.POST.get('altura')                 
        v_presion = request.POST.get('presion')
        v_temperatura = request.POST.get('temperatura')      
        v_frecuencia = request.POST.get('frecuencia')         
        v_alergias = request.POST.get('alergias')            
        v_sintomas = request.POST.get('sintomas')
        v_diagnostico = request.POST.get('diagnostico')
        v_tratamiento = request.POST.get('tratamiento')
        
        nuevo_historial = Historial.objects.create(
            paciente=paciente_actual,
            fecha_consulta=timezone.now().date(),
            peso=v_peso,
            altura=v_altura,                                  
            presion_arterial=v_presion,
            temperatura=v_temperatura,                        
            frecuencia_cardiaca=v_frecuencia,                
            alergias=v_alergias,                             
            sintomas=v_sintomas,
            diagnostico=v_diagnostico,
            tratamiento=v_tratamiento
        )
        
        if cita_pendiente:
            cita_pendiente.atendida = True
            cita_pendiente.en_consulta = False
            cita_pendiente.save()
            
        request.session['abrir_receta_id'] = nuevo_historial.id
        
        messages.success(request, "¡Consulta terminada! Generando receta...")
        return redirect('panel_medico')

    return render(request, 'crear_historial.html', {
        'paciente': paciente_actual,
        'consultas': consultas_previas,
    })

@login_required
def panel_medico(request):
    es_medico = request.user.groups.filter(name='Medico').exists()
    es_admin = request.user.is_superuser
    
    if es_medico == False and es_admin == False:
        messages.error(request, "¡Alto ahí! Esta zona es exclusiva para los médicos.")

        if request.user.groups.filter(name='Recepcionista').exists():
            return redirect('agenda')
        
        else:
            return redirect('inicio')
        
    hoy = date.today()
    citas_hoy = Cita.objects.filter(fecha=hoy, atendida=False).order_by('hora')
    receta_id = request.session.pop('abrir_receta_id', None)
    query = request.GET.get('q')

    if query:
        pacientes = Paciente.objects.filter(nombre_completo__icontains=query)

    else:
        pacientes = Paciente.objects.all()[:10]
        
    return render(request, 'panel_medico.html', {
        'citas': citas_hoy,
        'pacientes': pacientes,
        'receta_id': receta_id
    })

@login_required
def historial_clinico(request, paciente_id):
    es_medico = request.user.groups.filter(name='Medico').exists()
    es_admin = request.user.is_superuser
    
    if es_medico == False and es_admin == False:
        messages.error(request, "¡Alto ahí! Esta zona es exclusiva para los médicos.")

        if request.user.groups.filter(name='Recepcionista').exists():
            return redirect('agenda')
        
        else:
            return redirect('inicio')
            
    paciente_actual = get_object_or_404(Paciente, id=paciente_id)
    cita_pendiente = Cita.objects.filter(paciente=paciente_actual, fecha=date.today(), atendida=False).first()
    
    if cita_pendiente and cita_pendiente.en_consulta == False:
        cita_pendiente.en_consulta = True
        cita_pendiente.save()

    if request.method == 'POST':
        v_peso = request.POST.get('peso')
        v_presion = request.POST.get('presion')
        v_temperatura = request.POST.get('temperatura')
        v_frecuencia = request.POST.get('frecuencia')
        v_alergias = request.POST.get('alergias')
        v_sintomas = request.POST.get('sintomas')
        v_diagnostico = request.POST.get('diagnostico')
        v_tratamiento = request.POST.get('tratamiento')
        
        nuevo_historial = Historial.objects.create(
            paciente=paciente_actual,
            fecha_consulta=timezone.now().date(),
            peso=v_peso,
            presion_arterial=v_presion,
            temperatura=v_temperatura,
            frecuencia_cardiaca=v_frecuencia,
            alergias=v_alergias,
            sintomas=v_sintomas,
            diagnostico=v_diagnostico,
            tratamiento=v_tratamiento
        )
        
        if cita_pendiente:
            cita_pendiente.atendida = True
            cita_pendiente.en_consulta = False
            cita_pendiente.save()
            
        request.session['abrir_receta_id'] = nuevo_historial.id
        
        messages.success(request, f"¡Nota médica de {paciente_actual.nombre_completo} guardada con éxito!")
        return redirect('panel_medico')

    return render(request, 'historial_clinico.html', {
        'paciente': paciente_actual
    })

@login_required
def agenda(request):
    es_recepcionista = request.user.groups.filter(name='Recepcionista').exists()
    es_admin = request.user.is_superuser
    
    if es_recepcionista == False and es_admin == False:
        messages.error(request, "¡Alto ahí! No tienes permiso para entrar a esta zona.")

        if request.user.groups.filter(name='Medico').exists():
            return redirect('panel_medico')
        
        else:
            return redirect('inicio')

    hoy = date.today()
    query = request.GET.get('q')
    
    if query:
        citas = Cita.objects.filter(paciente__nombre_completo__icontains=query, pagada=False).order_by('fecha', 'hora')

    else:
        citas = Cita.objects.filter(fecha=hoy, pagada=False).order_by('hora')
        
    return render(request, 'agenda.html', {'citas': citas})

@login_required(login_url='/login/')
def agendar_cita(request):
    es_recepcionista = request.user.groups.filter(name='Recepcionista').exists()
    es_admin = request.user.is_superuser
    
    if es_recepcionista == False and es_admin == False:
        messages.error(request, "¡Alto ahí! No tienes permiso para agendar citas.")

        if request.user.groups.filter(name='Medico').exists():
            return redirect('panel_medico')
        
        else:
            return redirect('inicio')

    pacientes_lista = Paciente.objects.all()

    if request.method == 'POST':
        v_paciente_id = request.POST.get('paciente_id')
        v_fecha = request.POST.get('fecha')
        v_hora = request.POST.get('hora')

        datos_previos = {
            'paciente': v_paciente_id,
            'fecha': v_fecha,
            'hora': v_hora
        }
        
        fecha_obj = datetime.strptime(v_fecha, "%Y-%m-%d").date()
        hora_obj = datetime.strptime(v_hora, "%H:%M").time()
        ahora = datetime.now()

        if fecha_obj < ahora.date():
            messages.error(request, "¡Error! No puedes agendar citas en días pasados.")
            return render(request, 'agendar_cita.html', {'datos': datos_previos, 'pacientes': pacientes_lista})

        if fecha_obj == ahora.date() and hora_obj < ahora.time():
            messages.error(request, "¡Error! Esa hora ya pasó. Elige una hora válida para el día de hoy.")
            return render(request, 'agendar_cita.html', {'datos': datos_previos, 'pacientes': pacientes_lista})

        paciente_real = get_object_or_404(Paciente, id=v_paciente_id)
        horario_ocupado = Cita.objects.filter(fecha=v_fecha, hora=v_hora).exists()
        
        if horario_ocupado == True:
            messages.error(request, "¡Error! Ese horario ya está ocupado por otro paciente.")
            datos_previos = {
                'paciente': v_paciente_id,
                'fecha': v_fecha,
                'hora': v_hora
            }
            return render(request, 'agendar_cita.html', {
                'datos': datos_previos, 
                'pacientes': pacientes_lista
            })
            
        else:
            Cita.objects.create(
                paciente=paciente_real,
                fecha=v_fecha,
                hora=v_hora
            )
            messages.success(request, "¡Cita agendada con éxito!")
            return redirect('agenda')
        
    return render(request, 'agendar_cita.html', {'pacientes': pacientes_lista})

@login_required
def cancelar_cita(request, id_cita):
    es_recepcionista = request.user.groups.filter(name='Recepcionista').exists()
    es_admin = request.user.is_superuser
    
    if es_recepcionista == False and es_admin == False:
        messages.error(request, "¡Alto ahí! No tienes permiso para entrar a esta zona.")

        if request.user.groups.filter(name='Medico').exists():
            return redirect('panel_medico')
        
        else:
            return redirect('inicio')

    cita_a_borrar = get_object_or_404(Cita, id=id_cita)
    cita_a_borrar.delete()
    return redirect('agenda')

@login_required
def ver_expediente(request, paciente_id):
    es_medico = request.user.groups.filter(name='Medico').exists()
    es_admin = request.user.is_superuser 
    
    if es_medico == False and es_admin == False:
        messages.error(request, "¡Alto ahí! Esta zona es exclusiva para los médicos.")

        if request.user.groups.filter(name='Recepcionista').exists():
            return redirect('agenda')
        
        else:
            return redirect('inicio')

    paciente_actual = get_object_or_404(Paciente, id=paciente_id)
    consultas = Historial.objects.filter(paciente=paciente_actual).order_by('-fecha_consulta', '-id')
    
    return render(request, 'ver_expediente.html', {
        'paciente': paciente_actual,
        'consultas': consultas
    })

@login_required
def registrar_paciente(request):
    es_recepcionista = request.user.groups.filter(name='Recepcionista').exists()
    es_admin = request.user.is_superuser
    
    if es_recepcionista == False and es_admin == False:
        messages.error(request, "¡Alto ahí! No tienes permiso para entrar a esta zona.")
        if request.user.groups.filter(name='Medico').exists():
            return redirect('panel_medico')
        else:
            return redirect('inicio')
    
    if request.method == 'POST':
        v_nombre = request.POST.get('nombre')
        v_correo = request.POST.get('correo')
        v_telefono = request.POST.get('telefono')
        v_fecha_nac = request.POST.get('fecha_nacimiento')
        v_fecha_cita = request.POST.get('fecha_cita')
        v_hora_cita = request.POST.get('hora_cita')

        datos_ingresados = {
            'nombre': v_nombre,
            'correo': v_correo, 
            'telefono': v_telefono,
            'fecha_nacimiento': v_fecha_nac,
            'fecha_cita': v_fecha_cita,
            'hora_cita': v_hora_cita,
        }

        if not v_nombre.replace(" ", "").isalpha():
            messages.error(request, "¡Error! El nombre solo debe contener letras, sin números ni símbolos especiales.")
            return render(request, 'registrar_paciente.html', datos_ingresados)

        if v_telefono:
            if not v_telefono.isdigit():
                messages.error(request, "¡Error! El teléfono solo debe contener números, sin espacios ni guiones.")
                return render(request, 'registrar_paciente.html', datos_ingresados)
            if len(v_telefono) != 10:
                messages.error(request, "¡Error! El teléfono debe tener exactamente 10 dígitos.")
                return render(request, 'registrar_paciente.html', datos_ingresados)

        if v_correo:
            if "@" not in v_correo or "." not in v_correo:
                messages.error(request, "¡Error! Ingresa un correo electrónico válido.")
                return render(request, 'registrar_paciente.html', datos_ingresados)

        fecha_obj = datetime.strptime(v_fecha_cita, "%Y-%m-%d").date()
        hora_obj = datetime.strptime(v_hora_cita, "%H:%M").time()
        ahora = datetime.now()

        if fecha_obj < ahora.date():
            messages.error(request, "¡Error! No puedes agendar citas en días pasados.")
            return render(request, 'registrar_paciente.html', datos_ingresados)

        if fecha_obj == ahora.date() and hora_obj < ahora.time():
            messages.error(request, "¡Error! Esa hora ya pasó. Elige una hora válida para el día de hoy.")
            return render(request, 'registrar_paciente.html', datos_ingresados)

        horario_ocupado = Cita.objects.filter(fecha=v_fecha_cita, hora=v_hora_cita).exists()
        
        if horario_ocupado:
            messages.error(request, "¡Error! Ese horario ya está ocupado por otra persona.")
            return render(request, 'registrar_paciente.html', datos_ingresados)

        nuevo_paciente = Paciente.objects.create(
            nombre_completo=v_nombre, 
            correo=v_correo,
            telefono=v_telefono,
            fecha_nacimiento=v_fecha_nac
        )
        
        Cita.objects.create(
            paciente=nuevo_paciente,
            fecha=v_fecha_cita,
            hora=v_hora_cita
        )
        
        messages.success(request, "¡Paciente registrado y cita agendada con éxito!")
        return redirect('agenda')
        
    return render(request, 'registrar_paciente.html')

@login_required
def finalizar_cita(request, cita_id):
    cita_a_finalizar = get_object_or_404(Cita, id=cita_id)
    cita_a_finalizar.pagada = True
    cita_a_finalizar.save()
    
    messages.success(request, "¡Pago registrado y cita finalizada correctamente!")
    return redirect('agenda')

@login_required
def descargar_receta_pdf(request, historial_id):
    consulta = get_object_or_404(Historial, id=historial_id)
    template_path = 'receta_pdf.html'
    context = {'consulta': consulta}
    response = HttpResponse(content_type='application/pdf')
    response['Content-Disposition'] = f'inline; filename="Receta_{consulta.paciente.nombre_completo}.pdf"'
    template = get_template(template_path)
    html = template.render(context)
    pisa_status = pisa.CreatePDF(html, dest=response)
    
    if pisa_status.err:
        return HttpResponse('Hubo un error al generar el PDF: <pre>' + html + '</pre>')
    
    return response

@login_required
def eliminar_paciente(request, paciente_id):
    if not request.user.is_superuser:
        messages.error(request, "Acceso denegado. Solo el Administrador puede eliminar registros médicos.")
        return redirect('inicio')
        
    paciente = get_object_or_404(Paciente, id=paciente_id)
    nombre = paciente.nombre_completo
    paciente.delete()
    
    messages.success(request, f"¡El paciente {nombre} y todo su historial han sido eliminados por completo!")
    
    return redirect('panel_medico')