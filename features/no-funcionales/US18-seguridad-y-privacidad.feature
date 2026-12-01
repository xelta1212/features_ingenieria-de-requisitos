# language: es
Característica: US18 - Privacidad y seguridad de los datos del alumno (no funcional: seguridad)
  Como estudiante de programación
  Deseo que solo mi docente vea mis datos y que no se capture nada fuera del IDE
  Para confiar en la herramienta

  Escenario: Acceso autorizado del docente de la sección
    Dado que el alumno "U20251X001" pertenece a la sección "SW51"
    Y el docente "Roberto" está asignado a la sección "SW51"
    Cuando Roberto consulta el detalle del alumno "U20251X001"
    Entonces el sistema muestra el detalle de telemetría del alumno

  Escenario: Intento de acceso no autorizado
    Dado que la docente "Carla" está asignada solo a la sección "SW52"
    Cuando intenta consultar el detalle del alumno "U20251X001" de la sección "SW51"
    Entonces el sistema responde "Acceso no autorizado"
    Y el intento queda registrado en la bitácora de seguridad

  Escenario: Captura limitada al IDE y transmisión cifrada
    Dado que el agente está activo
    Cuando el estudiante abre un navegador web y otras aplicaciones
    Entonces el agente no registra datos de esas aplicaciones
    Y los eventos del IDE se envían solo por HTTPS con TLS 1.2 o superior

  Escenario: Aviso de tratamiento de datos en el primer uso
    Dado que el estudiante usa LabPulse por primera vez
    Cuando inicia sesión en el agente
    Entonces se muestra el aviso de tratamiento de datos personales según la Ley N.° 29733
    Y la telemetría se activa solo después de que el estudiante acepta el aviso
