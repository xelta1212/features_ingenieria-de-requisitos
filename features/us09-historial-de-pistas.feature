# language: es
Característica: US09 - Historial de pistas
  Como estudiante de programación
  Deseo consultar las pistas que recibí en la sesión
  Para repasarlas si me vuelvo a perder

  Escenario: Consultar el historial de pistas
    Dado que Mateo recibió 3 pistas en la sesión actual
    Y cerró el panel de la última pista
    Cuando abre la pestaña "Historial de pistas"
    Entonces ve las 3 pistas en orden cronológico con su hora

  Escenario: Historial vacío
    Dado que Mateo no ha recibido pistas en la sesión actual
    Cuando abre la pestaña "Historial de pistas"
    Entonces se muestra el mensaje "Aún no has recibido pistas en esta sesión"
