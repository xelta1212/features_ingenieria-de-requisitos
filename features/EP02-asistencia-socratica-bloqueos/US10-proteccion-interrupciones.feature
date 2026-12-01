# language: es
Característica: US10 - Protección ante interrupciones técnicas
  Como estudiante de programación
  Deseo que la IA no me envíe retos de código cuando el fallo es del entorno
  Para evitar confusiones innecesarias

  Escenario: Modo stand-by del motor por falla de entorno
    Dado que Mateo ejecuta su programa
    Cuando el analizador detecta una falla de permisos de red
    Entonces el motor socrático entra en modo stand-by
    Y se muestra el mensaje "Problema del equipo, no de tu código. Se notificó al docente"
    Y no se envían retos de lógica

  Escenario: Reactivación al resolverse la falla
    Dado que el motor socrático está en modo stand-by
    Cuando la conexión de red se restablece
    Y Mateo obtiene el error de compilación "C2143"
    Entonces el motor socrático se reactiva
