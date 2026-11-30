# language: es
Característica: US05 - Personalización del umbral de bloqueo
  Como docente de laboratorio
  Deseo configurar el tiempo de tolerancia antes de considerar bloqueado a un alumno
  Para adaptar las alertas a la complejidad de la práctica

  Esquema del escenario: Validación del tiempo de tolerancia
    Dado que el docente configura la sesión "Laboratorio 05" con tolerancia vigente de 10 minutos
    Cuando ingresa "<minutos>" en el campo "Tiempo de tolerancia"
    Entonces el sistema muestra "<mensaje>"
    Y el tiempo de tolerancia vigente es <vigente> minutos

    Ejemplos:
      | minutos | mensaje                               | vigente |
      | 15      | Configuración guardada                | 15      |
      | 3       | Configuración guardada                | 3       |
      | 2       | Ingrese un valor entre 3 y 60 minutos | 10      |
      | 90      | Ingrese un valor entre 3 y 60 minutos | 10      |

  Escenario: Alerta por tiempo con el nuevo umbral
    Dado que el tiempo de tolerancia es de 15 minutos
    Cuando un alumno pasa 12 minutos sin una compilación exitosa
    Entonces su tarjeta no cambia a color "rojo" por tiempo
