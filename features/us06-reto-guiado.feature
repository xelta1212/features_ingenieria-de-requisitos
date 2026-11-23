# language: es
Característica: US06 - Despliegue de reto guiado inteligente
  Como estudiante de programación
  Deseo recibir un micro-reto guiado cuando me bloqueo
  Para descubrir la solución sin que la IA escriba el código por mí

  Antecedentes:
    Dado que el estudiante "Mateo" trabaja en el "Ejercicio 3 - Arreglos" en Visual Studio
    Y el tiempo de tolerancia de la sesión es de 10 minutos

  Escenario: Despliegue del reto guiado
    Dado que Mateo lleva 10 minutos sin una compilación exitosa
    Cuando el motor de IA analiza el error "C2065 suma identificador no declarado"
    Entonces se muestra el panel "Reto guiado" con una pregunta sobre la declaración de "suma"
    Y el editor de código sigue disponible para escribir

  Escenario: Bloqueo de código en la respuesta de la IA
    Dado que el motor de IA generó una sugerencia que contiene la línea "int suma = 0;"
    Cuando el filtro de salida revisa la sugerencia
    Entonces la línea de código se elimina de la sugerencia
    Y solo se muestra la pregunta guía al estudiante

  Escenario: Servicio de IA no disponible
    Dado que el servicio de IA no responde en 10 segundos
    Cuando corresponde mostrar un reto guiado
    Entonces se muestra el mensaje "Pista no disponible por ahora; puedes pedir apoyo al docente"
    Y la estación de Mateo se marca en el dashboard del docente
