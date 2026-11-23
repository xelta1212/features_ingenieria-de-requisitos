# language: es
Característica: US04 - Marcar estudiantes atendidos
  Como docente de laboratorio
  Deseo marcar a los estudiantes que ya atendí
  Para no duplicar la supervisión y enfocarme en los pendientes

  Escenario: Marcar a un estudiante como atendido
    Dado que la estación "PC-07" está en color "rojo"
    Cuando el docente presiona el botón "Atendido" en la tarjeta
    Entonces la tarjeta se muestra sombreada
    Y se registra la hora de atención

  Escenario: Reincidencia después de la atención
    Dado que la estación "PC-07" está marcada como "Atendido"
    Cuando el alumno registra 4 compilaciones fallidas consecutivas después de la atención
    Entonces la marca "Atendido" se retira
    Y la tarjeta vuelve al color "rojo"
