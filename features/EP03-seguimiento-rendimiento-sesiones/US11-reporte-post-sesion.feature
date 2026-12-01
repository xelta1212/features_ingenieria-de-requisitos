# language: es
Característica: US11 - Exportación de reporte post-sesión
  Como docente de laboratorio
  Deseo exportar un reporte al finalizar la sesión
  Para ajustar la siguiente práctica según los errores más frecuentes

  Esquema del escenario: Descarga del reporte en el formato elegido
    Dado que la sesión "Laboratorio 05 - Punteros" finalizó con telemetría registrada
    Cuando el docente presiona "Generar reporte" y elige el formato "<formato>"
    Entonces se descarga un archivo "<archivo>"
    Y el archivo contiene el top 5 de errores y el tiempo promedio de resolución

    Ejemplos:
      | formato | archivo                    |
      | PDF     | reporte-laboratorio-05.pdf |
      | CSV     | reporte-laboratorio-05.csv |

  Escenario: Sesión sin datos de telemetría
    Dado que la sesión "Laboratorio 06" finalizó sin eventos de telemetría
    Cuando el docente presiona "Generar reporte"
    Entonces se muestra el mensaje "No hay datos suficientes para generar el reporte"
    Y no se descarga ningún archivo
