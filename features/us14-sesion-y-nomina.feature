# language: es
Característica: US14 - Creación de sesión y vinculación de alumnos
  Como docente de laboratorio
  Deseo crear la sesión de laboratorio y cargar la lista de alumnos de mi sección
  Para que la telemetría se asocie solo a mis estudiantes

  Escenario: Sesión creada con una nómina válida
    Dado que el docente "Roberto" ingresa a "Nueva sesión"
    Cuando carga la nómina "SW51.csv" con 30 alumnos y define el horario de 10:00 a 12:00
    Entonces la sesión queda creada
    Y el dashboard se habilita solo para esos 30 alumnos en ese horario

  Esquema del escenario: Nómina con errores
    Dado que el docente "Roberto" ingresa a "Nueva sesión"
    Cuando carga una nómina con el problema "<problema>"
    Entonces se muestra el mensaje "<mensaje>"
    Y la sesión no se crea

    Ejemplos:
      | problema                   | mensaje                              |
      | falta la columna codigo    | Falta la columna obligatoria: codigo |
      | codigo U20251X001 repetido | Fila 12: código duplicado U20251X001 |
