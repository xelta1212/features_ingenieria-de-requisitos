# language: es
Característica: US16 - Bajo impacto del agente de telemetría (no funcional: rendimiento)
  Como estudiante de programación
  Deseo que el agente de telemetría no ralentice mi computadora
  Para programar y compilar con normalidad durante el laboratorio

  Escenario: Consumo de recursos del agente durante la compilación
    Dado que el agente de LabPulse está activo en una PC del laboratorio
    Y Visual Studio 2022 tiene abierto el proyecto del ejercicio
    Cuando el estudiante compila el proyecto 20 veces durante 10 minutos
    Entonces el uso promedio de CPU del agente es menor o igual a 3%
    Y el uso de memoria del agente es menor o igual a 100 MB
    Y el tiempo de compilación no aumenta más de 5% respecto a la medición sin agente

  Escenario: Envío diferido ante red inestable
    Dado que la PC pierde la conexión de red
    Cuando el estudiante compila y se generan eventos de telemetría
    Entonces los eventos se guardan en una cola local de máximo 5 MB
    Y Visual Studio no se congela
    Y los eventos se envían al servidor cuando se recupera la conexión
