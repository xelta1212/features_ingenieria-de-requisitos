# language: es
Característica: US08 - Barra de progreso personal
  Como estudiante de programación
  Deseo ver un indicador de mis ejercicios completados
  Para percibir mi avance y mantener la motivación

  Esquema del escenario: Avance de la barra de progreso
    Dado que Mateo tiene 2 de 5 ejercicios completados
    Cuando envía el ejercicio con compilación "<compilacion>" y <casos> de 5 casos de prueba aprobados
    Entonces la barra de progreso muestra "<progreso>"
    Y se muestra el mensaje "<mensaje>"

    Ejemplos:
      | compilacion | casos | progreso | mensaje                                           |
      | exitosa     | 5     | 3 de 5   | Ejercicio completado                              |
      | exitosa     | 3     | 2 de 5   | Compila, pero aún no cumple el resultado esperado |
