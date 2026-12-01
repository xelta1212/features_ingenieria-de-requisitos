# language: es
Característica: US13 - Comparativo de evolución del aula
  Como docente de laboratorio
  Deseo comparar el rendimiento del aula entre la semana 1 y la semana actual
  Para evaluar si la asistencia socrática mejora la lógica del grupo

  Escenario: Gráfico comparativo con datos suficientes
    Dado que el curso tiene datos de las semanas 1 a 6
    Cuando el docente selecciona "Comparativa de evolución"
    Entonces se muestra un gráfico de barras con la cantidad de bloqueos por semana

  Escenario: Datos insuficientes
    Dado que el curso tiene datos solo de la semana 1
    Cuando el docente selecciona "Comparativa de evolución"
    Entonces se muestra el mensaje "Se necesitan al menos dos semanas de datos"
