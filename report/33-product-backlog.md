## 3.3. Product Backlog

A continuación se presenta el Product Backlog del proyecto, ordenado según el valor de negocio que aporta cada funcionalidad. Se ha priorizado el flujo principal de generación de valor (Landing Page, Publicación de Carga, Búsqueda y Emparejamiento) por encima de las tareas estrictamente técnicas o de configuración de perfiles, garantizando así un enfoque centrado en el usuario y en la viabilidad del negocio logístico.

La estimación de esfuerzo se ha realizado utilizando *Story Points* basados en la serie de Fibonacci (1, 2, 3, 5, 8), considerando la complejidad técnica, la incertidumbre y el esfuerzo requerido para cada User Story.

El Product Backlog reúne 48 User Stories (incluidas 8 del Landing Page y 12 Technical Stories de la RESTful API) que suman 198 Story Points. Las User Stories del Landing Page se ubican al inicio porque se trabajan desde el primer Sprint, y las de registro y autenticación se ubican después del flujo principal de valor.


| # Orden | User Story Id | Título | Descripción | Story Points |
|---|---|---|---|---|
| 1 | **US04** | Landing Page: Propuesta para Transportistas | Como visitante del segmento Transportista quiero visualizar los beneficios de la aplicación en el sitio web estático para comprender cómo me ayuda a rentabilizar mis viajes vacíos. | 2 |
| 2 | **US05** | Landing Page: Propuesta para Emprendedores | Como visitante del segmento Emprendedor quiero identificar cómo la plataforma asegura mis envíos en el sitio web estático para decidir registrarme con total confianza. | 2 |
| 3 | **US34** | Landing Page: Acceso a la Web Application por Segmento | Como visitante del segmento Transportista o Emprendedor quiero pasar del sitio web estático al registro de la Web Application con mi rol ya elegido para empezar a usar Trazza sin pasos extra. | 2 |
| 4 | **US25** | Landing Page: Testimonios de Éxito | Como visitante del segmento Emprendedor quiero leer testimonios de otros usuarios en el sitio web estático para validar la credibilidad de la plataforma. | 2 |
| 5 | **US32** | Landing Page: Planes de Suscripción | Como visitante del segmento Transportista quiero conocer los planes de suscripción y sus precios en el sitio web estático para elegir el que se ajusta a mi flota. | 2 |
| 6 | **US33** | Landing Page: Video About-the-Product | Como visitante quiero ver un video corto del producto en el sitio web estático para entender cómo funciona Trazza antes de registrarme. | 1 |
| 7 | **US35** | Landing Page: Cambio de Idioma | Como visitante quiero ver el sitio web estático en inglés o en español latinoamericano para entender la propuesta en mi idioma. | 2 |
| 8 | **US36** | Landing Page: Términos y Privacidad | Como visitante quiero consultar los términos y condiciones y la política de privacidad desde el sitio web estático para conocer mis derechos y obligaciones antes de registrarme. | 1 |
| 9 | **US08** | Publicación de Ruta de Retorno | Como transportista de carga terrestre quiero publicar mi ruta de regreso y la capacidad disponible de mi vehículo para recibir solicitudes de carga compatibles. | 5 |
| 10 | **US09** | Solicitud de Envío de Mercadería | Como pequeño o mediano emprendedor quiero solicitar el envío de mis productos especificando peso y destino para encontrar transportistas con espacio libre en dicha ruta. | 5 |
| 11 | **US10** | Sugerencias Automáticas de Carga | Como transportista de carga terrestre quiero recibir sugerencias automáticas de carga compatibles con mi ruta de retorno para no viajar con el flete vacío. | 5 |
| 12 | **US11** | Búsqueda Manual de Transportistas | Como pequeño emprendedor quiero buscar transportistas disponibles especificando fechas y rutas para elegir la mejor opción. | 5 |
| 13 | **US12** | Enviar Oferta por una Carga | Como transportista de carga terrestre quiero enviar una oferta con mi tarifa por una carga compatible con mi ruta de retorno para asegurar el viaje de regreso. | 5 |
| 14 | **US13** | Aceptar o Rechazar una Oferta | Como pequeño emprendedor quiero aceptar o rechazar la oferta de un transportista para cerrar el acuerdo del envío sin negociaciones extensas. | 5 |
| 15 | **US27** | Cancelación Temprana de Solicitud | Como pequeño emprendedor quiero poder cancelar mi solicitud de viaje antes del recojo de mercadería para anular la operación si tengo un imprevisto de última hora. | 5 |
| 16 | **US29** | Mensajería Integrada (Chat) | Como pequeño emprendedor quiero disponer de un canal de chat integrado en la plataforma para comunicarme con el transportista emparejado y coordinar rápidamente los pormenores del recojo. | 8 |
| 17 | **US15** | Visualización de Ubicación en Vivo | Como pequeño emprendedor quiero ver la ubicación de mi mercadería en tiempo real para tener tranquilidad durante el traslado. | 8 |
| 18 | **US16** | Confirmación de Recojo de Mercadería | Como transportista de carga terrestre quiero marcar en la aplicación cuando haya recogido la carga para iniciar formalmente el monitoreo del viaje. | 5 |
| 19 | **US17** | Confirmación de Entrega | Como transportista de carga terrestre quiero confirmar que la mercadería ha sido entregada en el destino para finalizar el viaje y habilitar las calificaciones. | 5 |
| 20 | **US41** | Fuente de Seguimiento del Viaje | Como transportista de carga terrestre quiero enviar la ubicación del viaje desde el GPS de mi celular o desde un dispositivo IoT del vehículo para que el emprendedor pueda seguir su carga. | 3 |
| 21 | **US30** | Alerta de Desvío en Ruta | Como pequeño emprendedor quiero recibir una notificación automática si el camión se desvía más de 2 kilómetros de la ruta planificada para estar alerta ante posibles riesgos o retrasos. | 8 |
| 22 | **US31** | Confirmación de Recepción y Pago del Flete | Como pequeño emprendedor quiero confirmar la recepción conforme de la mercadería y registrar el pago del flete para cerrar el servicio con el transportista. | 8 |
| 23 | **US37** | Suscripción a un Plan | Como transportista de carga terrestre quiero suscribir mis vehículos a un plan para publicar rutas y acceder al seguimiento IoT según mis necesidades. | 5 |
| 24 | **US01** | Registro de Transportista | Como transportista de carga terrestre quiero registrar mis datos personales y los de mi vehículo en la plataforma para poder ofrecer mi disponibilidad en rutas de retorno. | 3 |
| 25 | **US02** | Registro de Emprendedor | Como pequeño o mediano emprendedor quiero registrar los datos de mi empresa en la plataforma para poder buscar transportistas disponibles y coordinar envíos de mercadería. | 3 |
| 26 | **US03** | Inicio de Sesión de Usuario | Como usuario registrado quiero iniciar sesión utilizando mis credenciales para acceder a las funcionalidades correspondientes a mi perfil. | 3 |
| 27 | **US26** | Validación de Identidad (KYC) | Como administrador del sistema quiero requerir y validar el documento de identidad de los usuarios para garantizar un ecosistema seguro y confiable entre transportistas y emprendedores. | 8 |
| 28 | **US28** | Gestión de Compensación (Lucro Cesante) | Como transportista de carga terrestre quiero recibir una compensación si el emprendedor cancela un viaje cuando ya pasó la hora de salida de mi ruta, para resarcir los gastos generados (lucro cesante). | 8 |
| 29 | **US19** | Calificación del Transportista | Como pequeño emprendedor quiero calificar de 1 a 5 estrellas al transportista tras finalizar un viaje para ayudar a construir su reputación en la plataforma. | 2 |
| 30 | **US20** | Calificación del Cliente | Como transportista de carga terrestre quiero calificar al emprendedor (cliente) según su nivel de cumplimiento y trato para alertar a otros conductores. | 2 |
| 31 | **US40** | Puntos de Fidelidad | Como usuario de Trazza quiero acumular puntos por mis viajes completados y mis calificaciones y canjearlos para obtener beneficios por usar la plataforma. | 3 |
| 32 | **US21** | Reportar Incidencias con la Carga | Como pequeño emprendedor quiero reportar una incidencia si mi mercadería llega dañada o incompleta para que quede registrada con evidencia y pueda resolverse. | 2 |
| 33 | **US23** | Registro de Nuevo Vehículo | Como transportista de carga terrestre quiero añadir los datos de un nuevo camión a mi perfil (dimensiones, capacidad) para poder asignarlo a diferentes viajes. | 3 |
| 34 | **US38** | Gestión de Conductores | Como transportista de carga terrestre dueño de flota quiero registrar a mis conductores y asignarlos a los viajes para que el emprendedor sepa quién lleva su carga. | 3 |
| 35 | **US39** | Direcciones Guardadas | Como usuario de Trazza quiero guardar mis direcciones frecuentes de recojo y entrega para publicar rutas y solicitudes más rápido. | 2 |
| 36 | **US24** | Historial de Envíos | Como pequeño emprendedor quiero visualizar el historial de mis envíos pasados para llevar un control de mis operaciones logísticas. | 5 |
| 37 | **US06** | Autenticación de Usuarios vía API (RESTful API) | Como Developer quiero un servicio de autenticación que valide credenciales y entregue un token para proteger de forma segura las rutas privadas de la API. | 5 |
| 38 | **US07** | Registro de Usuarios vía API (RESTful API) | Como Developer quiero un servicio de registro de nuevos usuarios que cifre las contraseñas antes de almacenarlas para garantizar la seguridad de la información en la base de datos. | 5 |
| 39 | **US14** | Consulta de Rutas Disponibles vía API (RESTful API) | Como Developer quiero un servicio de consulta que devuelva las rutas de retorno disponibles filtradas por origen y destino para mostrar los resultados en la aplicación cliente. | 5 |
| 40 | **US42** | Gestión de Solicitudes de Envío vía API (RESTful API) | Como Developer quiero un servicio para publicar, consultar y cancelar solicitudes de envío para que la aplicación cliente gestione la carga de los emprendedores. | 5 |
| 41 | **US43** | Gestión de Ofertas vía API (RESTful API) | Como Developer quiero un servicio para enviar, aceptar, rechazar y retirar ofertas para que la aplicación cliente cierre los acuerdos entre transportistas y emprendedores. | 5 |
| 42 | **US44** | Ciclo de Vida del Viaje vía API (RESTful API) | Como Developer quiero un servicio para asignar conductor, confirmar recojo, entrega y conformidad de un viaje para que la aplicación cliente refleje su estado real. | 5 |
| 43 | **US18** | Registro de Ubicación GPS vía API (RESTful API) | Como Developer quiero un servicio que reciba las coordenadas GPS de un viaje en curso y evalúe el desvío respecto a la ruta para alimentar el seguimiento en vivo. | 5 |
| 44 | **US45** | Suscripciones vía API (RESTful API) | Como Developer quiero un servicio para consultar planes y gestionar suscripciones para que la aplicación cliente habilite las funciones del plan del transportista. | 3 |
| 45 | **US46** | Liquidaciones y Compensaciones vía API (RESTful API) | Como Developer quiero un servicio para registrar el pago y la confirmación de liquidaciones de flete y compensaciones para que ambas partes tengan constancia del cierre económico del viaje. | 3 |
| 46 | **US22** | Registro de Calificaciones vía API (RESTful API) | Como Developer quiero un servicio para registrar las calificaciones entre usuarios y recalcular el promedio general del perfil afectado. | 5 |
| 47 | **US47** | Puntos de Fidelidad vía API (RESTful API) | Como Developer quiero un servicio para consultar y canjear puntos de fidelidad para que la aplicación cliente muestre el saldo y los beneficios del usuario. | 3 |
| 48 | **US48** | Gestión de Flota vía API (RESTful API) | Como Developer quiero un servicio para registrar, actualizar y desactivar vehículos y conductores para que la aplicación cliente gestione la flota del transportista. | 3 |

![Product Backlog 1](../assets/images/chapter3/product-backlog-1.jpeg)
![Product Backlog 2](../assets/images/chapter3/product-backlog-2.jpeg)

> Jira Product Backlog: [https://trazza.atlassian.net/jira/software/projects/SCRUM/boards/1/backlog?atlOrigin=eyJpIjoiNGVmMmVmN2MxM2VlNDY4NmI5ODdjZjllY2JlMzY2ZjkiLCJwIjoiaiJ9](https://trazza.atlassian.net/jira/software/projects/SCRUM/boards/1/backlog?atlOrigin=eyJpIjoiNGVmMmVmN2MxM2VlNDY4NmI5ODdjZjllY2JlMzY2ZjkiLCJwIjoiaiJ9)
