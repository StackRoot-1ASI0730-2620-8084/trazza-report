# Conclusiones y Recomendaciones

## Conclusiones

En esta sección se contrastan el Problem Statement, los assumptions y las hipótesis del Lean UX Process (sección 1.2.2) con lo que el equipo obtuvo en las entrevistas de needfinding (sección 2.2), la evaluación heurística (sección 5.3.3), las entrevistas de validación (sección 5.3.2) y los productos desplegados (sección 5.2).

**Sobre el Problem Statement.** Las entrevistas de needfinding confirmaron el problema planteado: el retorno sin carga fue el dolor central del 100 % de los transportistas entrevistados (entre el 45 % y el 90 % de sus viajes, o de 2 a 3 veces por semana), y el costo del transporte y el riesgo para la mercadería fueron el dolor del 100 % de los emprendedores. La brecha también se confirmó: ambos segmentos coordinan hoy por WhatsApp y llamadas, sin una herramienta que conecte la capacidad de retorno con la demanda.

**Sobre los assumptions.** El contraste con los segmentos dio los siguientes resultados:

* *Se confirmó* que ambos segmentos usan el celular como herramienta principal (100 % de los transportistas y 66,7 % de los emprendedores), por lo que la Web Application se diseñó con enfoque responsive y se probó en Mobile Web Browser (390 px).
* *Se confirmó* que la confianza es la condición de adopción: el 100 % de ambos segmentos pidió calificaciones, verificación del otro actor o seguimiento en tiempo real. Por eso se incorporaron la verificación de identidad con DNI, el registro con RUC, el Bounded Context Loyalty & Reputation y el monitoreo GPS.
* *Se ajustó* el assumption de negocio que proponía no cobrar nada: Trazza no cobra comisión por el flete, que se paga directamente entre las partes, pero se monetiza con planes de suscripción para transportistas (Rutas, IoT y Pack Flota).
* *Se ajustó* el assumption de un emparejamiento basado en IA: el producto empareja rutas de retorno y solicitudes de envío por compatibilidad de corredor, fecha y capacidad, y los entrevistados prefirieron conservar la negociación directa de la tarifa (100 % de los transportistas), por lo que la tarifa se acuerda en una propuesta entre las partes.

**Sobre las hipótesis.** El prototipo implementa el feature de cada hipótesis, pero las métricas de negocio (matches mensuales, DAU, CAC y retención) solo se pueden medir con la plataforma en operación real, por lo que quedan como criterios a medir después del lanzamiento:

| Hipótesis | Feature implementado | Evidencia obtenida | Estado |
| :--- | :--- | :--- | :--- |
| H1: +40 % de matches mensuales | Rutas de retorno, cargas sugeridas por corredor y propuestas | El 100 % de los transportistas esperaría de minutos a 45 minutos por una carga compatible. | Feature validado en needfinding; métrica por medir en operación. |
| H2: más de 500 DAU | Búsqueda de direcciones (Nominatim) y rutas por calles (OSRM) | El 100 % de los emprendedores publicaría sus envíos y recibiría ofertas si la plataforma es confiable. | Feature implementado; métrica por medir en operación. |
| H3: CAC menor a $5 USD | Monitoreo GPS en vivo, alertas de desvío y línea de tiempo del envío | El seguimiento en tiempo real fue condición de adopción para el 100 % de ambos segmentos. | Supuesto de valor confirmado; métrica por medir en operación. |
| H4: retención mayor al 60 % | Propuestas con chat de negociación y acuerdo aceptado por ambas partes | La negociación directa del precio fue el comportamiento del 100 % de los transportistas. | Supuesto de valor confirmado; métrica por medir en operación. |

**Sobre las validaciones.** La evaluación heurística identificó 12 problemas, ninguno de severidad 4; al cierre del Sprint 4 se resolvieron los de mayor prioridad, como el retiro de ofertas desde la Web Application. Los resultados de las entrevistas de validación con usuarios de ambos segmentos se registran en la sección 5.3.2.

**Sobre el proceso.** Scrum, como marco de trabajo ágil, junto con GitFlow, Conventional Commits y Semantic Versioning, permitió entregar en cada Sprint una nueva versión desplegada del Landing Page, de la Web Application y de los Web Services, con el aporte de cada integrante registrado en GitHub.

## Recomendaciones

Para el roadmap de los productos digitales de Trazza se recomienda:

* **Lanzamiento controlado en Lima Este:** operar con un grupo inicial de transportistas y emprendedores para medir las métricas de las hipótesis (matches mensuales, DAU, CAC y retención) con datos reales.
* **Servicios reales en lugar de simulados:** integrar la verificación de identidad con RENIEC y SUNAT, una pasarela de pagos para las suscripciones y dispositivos GPS/IoT físicos en los vehículos.
* **Ayuda y onboarding:** agregar una guía inicial para usuarios con bajo nivel de digitalización, que la evaluación heurística identificó como pendiente.
* **Aplicación móvil:** dado que ambos segmentos son móviles primero, evaluar una aplicación móvil para el transportista que envíe la ubicación en segundo plano durante el viaje.
* **Expansión de rutas:** extender el emparejamiento a rutas interprovinciales manteniendo la separación por bounded contexts para escalar sin acoplamiento.

# Video About-the-Team

En esta sección se presenta el video About-the-Team del equipo StackRoot. El video resume el proceso de trabajo seguido durante el desarrollo de Trazza. Abre con una sesión de trabajo real del equipo por Zoom. Luego presenta una retrospectiva narrada en voz en off sobre la demo de la Web Application desplegada. Cierra con el testimonio ante cámara de cada integrante, en el que describe las actividades que realizó, los outcomes que logró y las competencias que desarrolló en el curso.

**Video About-the-Team:** [upc-pre-202620-1asi0730-8084-StackRoot-about-the-team.mp4](https://upcedupe-my.sharepoint.com/:v:/g/personal/u202210836_upc_edu_pe/IQAt5NA6WnFsTJfeJ-k6G2fvAQsKkaWu2z4_EuQ4MBYeTwQ?e=TaB8gb&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D)

![Cuadro representativo del video About-the-Team](../assets/images/conclusiones/captura-about-the-team.jpg)

| Campo | Detalle |
| :--- | :--- |
| Duración | 11:16 minutos |
| Plataforma de publicación | Microsoft Stream |
| Fecha de publicación | 30/11/2026 |
| Participantes | Checalla Apaza, Emanuel Renato / Lozano Quispe, Fabricio Jofred / Medina Merma, Ingrid Melani / Peñaranda Caldas, Gabriel Augusto / Vite Celis, Rodrigo Matias |

### Pauta de secuencias

| Inicio (hh:mm:ss) | Sección | Contenido |
| :--- | :--- | :--- |
| 00:00:00 | Sesión de trabajo del equipo | Reunión de StackRoot por Zoom del 29/11/2026 con los cinco integrantes. |
| 00:00:50 | Presentación | Título del video, startup StackRoot y propuesta de valor de Trazza. |
| 00:00:57 | 01 · Nuestro proceso | Portada de la retrospectiva del equipo. |
| 00:01:00 | Retrospectiva en voz en off | Narración del proceso de trabajo sobre la demo de la Web Application desplegada. |
| 00:05:46 | 02 · Testimonios | Portada de los testimonios de los integrantes. |
| 00:05:49 | Testimonio de Peñaranda Caldas, Gabriel Augusto | Team Leader. Líder de Matchmaking & Routing y de Shared Kernel & Deployment. |
| 00:07:25 | Testimonio de Checalla Apaza, Emanuel Renato | Líder de IAM & Profiles. |
| 00:08:23 | Testimonio de Lozano Quispe, Fabricio Jofred | Líder de Payment & Billing. |
| 00:09:15 | Testimonio de Medina Merma, Ingrid Melani | Líder de Service Execution & Monitoring. |
| 00:10:11 | Testimonio de Vite Celis, Rodrigo Matias | Líder de Loyalty & Reputation. |
| 00:11:08 | Cierre | Agradecimiento y créditos del equipo StackRoot. |
