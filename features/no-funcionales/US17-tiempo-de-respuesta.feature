# language: es
Característica: US17 - Actualización del dashboard en 5 segundos o menos (no funcional: rendimiento)
  Como docente de laboratorio
  Deseo que el dashboard refleje los cambios en 5 segundos o menos
  Para intervenir a tiempo

  Esquema del escenario: Tiempo de actualización según cantidad de estaciones
    Dado que la sesión tiene <estaciones> estaciones activas enviando eventos
    Cuando se generan <eventos> eventos de compilación
    Entonces al menos el 95% de los cambios se reflejan en el dashboard en 5 segundos o menos

    Ejemplos:
      | estaciones | eventos |
      | 10         | 100     |
      | 30         | 300     |
      | 40         | 400     |

  Escenario: Pérdida de conexión del dashboard
    Dado que el dashboard está abierto
    Cuando pierde la conexión con el servidor por más de 5 segundos
    Entonces muestra el aviso "Datos desactualizados - reconectando"
    Y muestra la hora de la última actualización
