# language: es
Característica: US12 - Alerta de riesgo de abandono
  Como docente de laboratorio
  Deseo ser notificado si un estudiante muestra estancamiento severo durante varias sesiones
  Para ofrecerle tutoría antes de que abandone el curso

  Esquema del escenario: Clasificación del riesgo según el historial
    Dado que el alumno "U20251X001" permaneció en rojo más del 60% del tiempo en <laboratorios> laboratorios consecutivos
    Cuando el sistema actualiza el historial al cerrar la sesión
    Entonces el estado del alumno en el dashboard es "<estado>"

    Ejemplos:
      | laboratorios | estado             |
      | 1            | En observación     |
      | 2            | En observación     |
      | 3            | Riesgo de abandono |

  Escenario: Detalle de la alerta de riesgo
    Dado que el alumno "U20251X001" tiene la alerta "Riesgo de abandono"
    Cuando el docente abre la alerta
    Entonces ve el historial de los 3 laboratorios con el porcentaje de tiempo en rojo
