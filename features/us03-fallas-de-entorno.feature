# language: es
Característica: US03 - Diferenciación entre errores de código y fallas de entorno
  Como docente de laboratorio
  Deseo que el sistema me indique si el problema de un alumno es de entorno y no de programación
  Para derivarlo a soporte de TI sin interrumpir la enseñanza

  Esquema del escenario: Clasificación del tipo de falla
    Dado que el agente monitorea la estación "PC-03"
    Cuando se registra el evento "<evento>"
    Entonces la estación se clasifica como "<clasificacion>"
    Y el indicador de la tarjeta es "<indicador>"

    Ejemplos:
      | evento                                     | clasificacion    | indicador         |
      | Pérdida de conexión de red                 | Falla de entorno | Ícono amarillo TI |
      | Acceso denegado a la carpeta del proyecto  | Falla de entorno | Ícono amarillo TI |
      | C2065 identificador no declarado           | Error de código  | Color según US01  |
      | C2143 error de sintaxis falta punto y coma | Error de código  | Color según US01  |

  Escenario: Las fallas de entorno no cuentan en el ranking de conceptos
    Dado que la estación "PC-03" está clasificada como "Falla de entorno"
    Cuando el sistema calcula el ranking "Conceptos con más fallas"
    Entonces los eventos de la estación "PC-03" no se incluyen en el cálculo
