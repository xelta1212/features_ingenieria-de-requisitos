# language: es
Característica: US07 - Ocultar la asistencia de la IA
  Como estudiante autodidacta
  Deseo ocultar las sugerencias de la IA
  Para resolver el problema por mi cuenta

  Escenario: Ocultar la asistencia
    Dado que el panel "Reto guiado" está visible
    Cuando Mateo selecciona "Prefiero resolverlo solo"
    Entonces el panel se oculta
    Y no se muestran nuevos retos durante 15 minutos

  Escenario: Reactivar la asistencia manualmente
    Dado que Mateo silenció la asistencia hace 5 minutos
    Cuando presiona "Pedir pista"
    Entonces la asistencia se reactiva
    Y se muestra el reto pendiente
