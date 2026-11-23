# language: es
Característica: US15 - Calificación de la utilidad de la pista
  Como estudiante de programación
  Deseo calificar si la pista de la IA me fue útil
  Para que las siguientes pistas se ajusten mejor a mi forma de aprender

  Escenario: Calificar una pista útil
    Dado que Mateo superó el error con ayuda de una pista
    Cuando avanza al siguiente ejercicio
    Entonces aparece el control de pulgar arriba y pulgar abajo durante 10 segundos
    Y el editor de código sigue disponible

  Escenario: El estudiante no responde
    Dado que aparece el control de calificación
    Cuando Mateo no responde en 10 segundos
    Entonces el control desaparece
    Y no se vuelve a mostrar para esa pista
