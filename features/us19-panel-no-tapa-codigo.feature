# language: es
Característica: US19 - El panel de pistas no tapa el código (no funcional: usabilidad)
  Como estudiante de programación
  Deseo que el panel de pistas no tape mi código
  Para seguir leyendo y editando mientras lo consulto

  Esquema del escenario: Ubicación del panel según la resolución
    Dado que Mateo usa una pantalla con resolución "<resolucion>"
    Cuando se muestra un reto guiado
    Entonces el panel se presenta como "<formato>"
    Y el editor de código mantiene el foco y sigue editable

    Ejemplos:
      | resolucion | formato                                        |
      | 1920x1080  | Panel lateral acoplado de máximo 25% del ancho |
      | 1366x768   | Barra inferior colapsada de una línea          |

  Escenario: Expandir la barra en pantalla pequeña
    Dado que el reto se muestra como barra inferior colapsada
    Cuando Mateo hace clic en la barra
    Entonces la barra se expande y muestra la pregunta guía
    Y no cubre la línea donde está el cursor
