# EduTech Innovators – Acceptance Tests de LabPulse

## Propósito

Este repositorio contiene las pruebas de aceptación de **LabPulse**, escritas en lenguaje **Gherkin** (en español). Hay un archivo `.feature` por cada User Story del Product Backlog y cada escenario sale de sus criterios de aceptación. Las pruebas sirven para comprobar, antes y después de programar, que cada historia cumple lo que el docente o el estudiante necesita.

LabPulse es una plataforma de telemetría y aprendizaje asistido para laboratorios de programación universitarios: el docente ve en tiempo real qué alumnos están bloqueados (mapa de calor) y el estudiante recibe retos guiados de una IA que no le da la respuesta directa.

## Integrantes

| Integrante | Código | Aporte en el Cuarto Avance |
|---|---|---|
| Huillca Llimpi, Marynell | U20251K945 | Product Backlog y estimación (Planning Poker) |
| Rabines Quinton, Brighit Saori | U20251J655 | Wireframes US01 y US06 |
| Anton Porras, Guillermo Xavier | U20251E777 | Historias no funcionales (US16 a US19) |
| Ccanto Lulo, Admer Piter | U20251F179 | Impact Map y Agile Product Roadmap |

## Estructura

```
features_ingenieria-de-requisitos/
├── README.md
└── features/
    ├── EP01-monitoreo-telemetria-aula/
    │   ├── US01-mapa-de-calor.feature
    │   ├── US02-conceptos-con-mas-fallas.feature
    │   ├── US03-fallas-de-entorno.feature
    │   ├── US04-estudiantes-atendidos.feature
    │   └── US05-umbral-de-bloqueo.feature
    ├── EP02-asistencia-socratica-bloqueos/
    │   ├── US06-reto-guiado.feature
    │   ├── US07-ocultar-asistencia.feature
    │   ├── US08-barra-de-progreso.feature
    │   ├── US09-historial-de-pistas.feature
    │   └── US10-proteccion-interrupciones.feature
    ├── EP03-seguimiento-rendimiento-sesiones/
    │   ├── US11-reporte-post-sesion.feature
    │   ├── US12-riesgo-de-abandono.feature
    │   ├── US13-comparativo-evolucion.feature
    │   ├── US14-sesion-y-nomina.feature
    │   └── US15-calificar-pista.feature
    └── no-funcionales/
        ├── US16-rendimiento.feature
        ├── US17-tiempo-de-respuesta.feature
        ├── US18-seguridad-y-privacidad.feature
        └── US19-usabilidad.feature
```

## Épicas

| Epic | Nombre | Carpeta |
|---|---|---|
| EP01 | Monitoreo y telemetría en tiempo real del aula | `features/EP01-monitoreo-telemetria-aula/` |
| EP02 | Asistencia socrática y detección inteligente de bloqueos | `features/EP02-asistencia-socratica-bloqueos/` |
| EP03 | Seguimiento del rendimiento y gestión de sesiones | `features/EP03-seguimiento-rendimiento-sesiones/` |
| — | Historias no funcionales (US16 a US19) | `features/no-funcionales/` |

## Relación User Story – Epic – Prioridad

Ordenado según el Product Backlog (1 = mayor valor de negocio). Prioridad: Alta (#1 a #7), Media (#8 a #13), Baja (#14 a #19).

| # | US | Título | Epic | Tipo | Prioridad | SP | Sprint | Escenarios | Archivo |
|---|---|---|---|---|---|---|---|---|---|
| 1 | US01 | Visualización del mapa de calor del aula | EP01 | Funcional | Alta | 8 | 1 | 3 | `features/EP01-monitoreo-telemetria-aula/US01-mapa-de-calor.feature` |
| 2 | US16 | Bajo impacto del agente de telemetría | EP01 | No funcional (Rendimiento) | Alta | 5 | 1 | 2 | `features/no-funcionales/US16-rendimiento.feature` |
| 3 | US17 | Actualización del dashboard en ≤ 5 segundos | EP01 | No funcional (Tiempo de respuesta) | Alta | 3 | 1 | 2 | `features/no-funcionales/US17-tiempo-de-respuesta.feature` |
| 4 | US03 | Diferenciación entre errores de código y fallas de entorno | EP01 | Funcional | Alta | 3 | 1 | 2 | `features/EP01-monitoreo-telemetria-aula/US03-fallas-de-entorno.feature` |
| 5 | US06 | Despliegue de reto guiado inteligente | EP02 | Funcional | Alta | 8 | 2 | 3 | `features/EP02-asistencia-socratica-bloqueos/US06-reto-guiado.feature` |
| 6 | US07 | Ocultar la asistencia de la IA | EP02 | Funcional | Alta | 2 | 2 | 2 | `features/EP02-asistencia-socratica-bloqueos/US07-ocultar-asistencia.feature` |
| 7 | US19 | El panel de pistas no tapa el código | EP02 | No funcional (Usabilidad) | Alta | 2 | 2 | 2 | `features/no-funcionales/US19-usabilidad.feature` |
| 8 | US10 | Protección ante interrupciones técnicas | EP02 | Funcional | Media | 3 | 2 | 2 | `features/EP02-asistencia-socratica-bloqueos/US10-proteccion-interrupciones.feature` |
| 9 | US18 | Privacidad y seguridad de los datos del alumno | EP01 | No funcional (Seguridad y privacidad) | Media | 5 | 2 | 4 | `features/no-funcionales/US18-seguridad-y-privacidad.feature` |
| 10 | US02 | Agrupación de conceptos con más fallas | EP01 | Funcional | Media | 5 | 3 | 1 | `features/EP01-monitoreo-telemetria-aula/US02-conceptos-con-mas-fallas.feature` |
| 11 | US12 | Alerta de riesgo de abandono | EP03 | Funcional | Media | 5 | 3 | 2 | `features/EP03-seguimiento-rendimiento-sesiones/US12-riesgo-de-abandono.feature` |
| 12 | US04 | Marcar estudiantes atendidos | EP01 | Funcional | Media | 2 | 3 | 2 | `features/EP01-monitoreo-telemetria-aula/US04-estudiantes-atendidos.feature` |
| 13 | US11 | Exportación de reporte post-sesión | EP03 | Funcional | Media | 3 | 3 | 2 | `features/EP03-seguimiento-rendimiento-sesiones/US11-reporte-post-sesion.feature` |
| 14 | US08 | Barra de progreso personal | EP02 | Funcional | Baja | 3 | 3 | 1 | `features/EP02-asistencia-socratica-bloqueos/US08-barra-de-progreso.feature` |
| 15 | US05 | Personalización del umbral de bloqueo | EP01 | Funcional | Baja | 2 | 3 | 2 | `features/EP01-monitoreo-telemetria-aula/US05-umbral-de-bloqueo.feature` |
| 16 | US09 | Historial de pistas | EP02 | Funcional | Baja | 3 | 4 | 2 | `features/EP02-asistencia-socratica-bloqueos/US09-historial-de-pistas.feature` |
| 17 | US13 | Comparativo de evolución del aula | EP03 | Funcional | Baja | 5 | 4 | 2 | `features/EP03-seguimiento-rendimiento-sesiones/US13-comparativo-evolucion.feature` |
| 18 | US14 | Creación de sesión y vinculación de alumnos | EP03 | Funcional | Baja | 5 | 4 | 2 | `features/EP03-seguimiento-rendimiento-sesiones/US14-sesion-y-nomina.feature` |
| 19 | US15 | Calificación de la utilidad de la pista | EP03 | Funcional | Baja | 2 | 4 | 2 | `features/EP03-seguimiento-rendimiento-sesiones/US15-calificar-pista.feature` |

**Total:** 19 User Stories, 74 Story Points y 40 escenarios.

## Convenciones

- Un archivo por User Story, con el identificador del Product Backlog al inicio (`US01-...`).
- Nombres de carpetas y archivos en minúsculas, sin tildes ni espacios.
- Cada archivo empieza con `# language: es` y usa las palabras clave en español: `Característica`, `Antecedentes`, `Escenario`, `Esquema del escenario`, `Ejemplos`, `Dado`, `Cuando`, `Entonces`, `Y`.
- Las historias con valores límite (umbrales, porcentajes, tiempos) usan `Esquema del escenario` con tablas de `Ejemplos`.

## Tableros del proyecto

- Product Backlog: https://trello.com/b/ALbAvqdH/labpulse-product-backlog
- Sprint 1: https://trello.com/b/SwY6OBFP/labpulse-sprint-1
- Sprint 2: https://trello.com/b/6wvevVWt/labpulse-sprint-2
- Sprint 3: https://trello.com/b/o8WKJ5O9/labpulse-sprint-3
- Sprint 4: https://trello.com/b/uARRPooy/labpulse-sprint-4

Curso 1ASI0786 – Ingeniería de Requisitos · NRC 6975 · UPC · 2026-20
