# language: es
Característica: US01 - Visualización del mapa de calor del aula
  Como docente de laboratorio
  Deseo visualizar un mapa de calor del aula en mi panel
  Para identificar en segundos qué estaciones presentan mayor estancamiento

  Antecedentes:
    Dado que el docente "Roberto" inició la sesión "Laboratorio 05 - Punteros"
    Y el dashboard de LabPulse muestra 30 estaciones conectadas

  Esquema del escenario: Cambio de color según compilaciones fallidas consecutivas
    Dado que la estación "<estacion>" está en color "verde"
    Cuando el alumno registra <fallidas> compilaciones fallidas consecutivas
    Entonces la tarjeta de la estación se muestra en color "<color_final>"

    Ejemplos:
      | estacion | fallidas | color_final |
      | PC-07    | 2        | verde       |
      | PC-12    | 3        | verde       |
      | PC-07    | 4        | rojo        |
      | PC-21    | 6        | rojo        |

  Escenario: Restablecimiento a verde tras una compilación exitosa
    Dado que la estación "PC-07" está en color "rojo"
    Cuando el alumno logra una compilación exitosa
    Entonces la tarjeta de la estación vuelve al color "verde"

  Escenario: Estación sin datos de telemetría
    Dado que la estación "PC-15" está en color "verde"
    Cuando el agente de la estación deja de enviar datos durante más de 60 segundos
    Entonces la tarjeta se muestra en color "gris" con la etiqueta "Sin datos"
    Y la estación no se contabiliza como estancada
