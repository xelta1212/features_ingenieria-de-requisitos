# language: es
Característica: US02 - Agrupación de conceptos con más fallas
  Como docente de laboratorio
  Deseo ver una lista consolidada de los conceptos que más fallan en el aula
  Para pausar la práctica y dar una explicación grupal enfocada

  Antecedentes:
    Dado que la sesión "Laboratorio 05 - Punteros" tiene 30 alumnos conectados

  Esquema del escenario: Notificación según el porcentaje de alumnos afectados
    Cuando <afectados> alumnos presentan errores asociados al concepto "<concepto>"
    Entonces el concepto aparece en el ranking "Conceptos con más fallas"
    Y el tipo de aviso del concepto es "<aviso>"

    Ejemplos:
      | concepto                 | afectados | aviso                    |
      | Uso de punteros          | 6         | Notificación prioritaria |
      | Bucles for               | 9         | Notificación prioritaria |
      | Declaración de variables | 4         | Solo ranking             |
      | Arreglos                 | 1         | Solo ranking             |
