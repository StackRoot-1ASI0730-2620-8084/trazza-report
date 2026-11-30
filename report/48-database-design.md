# 4.8. Database Design

El diseño de base de datos de Trazza define la estructura utilizada para almacenar y relacionar la información generada por los principales procesos de la plataforma. La base de datos se encuentra organizada de acuerdo con los Bounded Contexts identificados mediante Domain-Driven Design (DDD), permitiendo mantener una separación lógica entre las responsabilidades de cada dominio.

Para la persistencia de la información se utiliza MySQL 8. El modelo considera las entidades que requieren almacenamiento permanente, sus claves primarias y foráneas, restricciones de unicidad e índices necesarios para mantener la integridad y facilitar la consulta de los datos. Las ubicaciones geográficas (rutas, solicitudes, seguimiento y direcciones guardadas) se almacenan en columnas espaciales de tipo `POINT` con SRID 4326, mientras que los datos personales sensibles, como el DNI y el teléfono, se guardan cifrados.

Los diagramas se elaboraron con PlantUML (diagram-as-code); sus fuentes están en `assets/diagram-as-code/trazza-er-diagram*.puml` y reflejan el esquema que usa la RESTful API. El diseño comprende 29 tablas, distribuidas en los siguientes Bounded Contexts: **IAM & Profiles**, **Matchmaking & Routing**, **Service Execution & Monitoring**, **Loyalty & Reputation** y **Payment & Billing**.

## 4.8.1. Entity-Relationship Diagram (ERD)

El diagrama completo de base de datos de Trazza integra las tablas pertenecientes a todos los Bounded Contexts y permite visualizar las relaciones necesarias para soportar el flujo principal de la plataforma.

El flujo de información comienza con los usuarios y sus respectivos perfiles. Los transportistas pueden registrar vehículos y conductores, y publicar rutas de retorno, mientras que los emprendedores pueden registrar solicitudes de envío. Las coincidencias entre ambos elementos generan propuestas de negociación que, al ser aceptadas, permiten iniciar un viaje logístico.

Durante el viaje se registran datos de seguimiento, posibles desviaciones e incidencias. Una vez realizado el servicio, la plataforma registra la liquidación del flete, y los participantes pueden calificarse entre sí y acumular puntos de lealtad. De forma independiente a los viajes, los transportistas pueden contratar suscripciones de monitoreo asociadas a sus vehículos.

Esta organización mantiene una separación lógica entre los distintos dominios de Trazza y, al mismo tiempo, utiliza claves foráneas para conservar la integridad referencial entre los datos que participan en procesos que atraviesan más de un Bounded Context.

A continuación, explicamos de forma sencilla cómo está organizada nuestra base de datos:

**1. IAM & Profiles**

El Bounded Context **IAM & Profiles** almacena la información necesaria para identificar a los usuarios, controlar su acceso y administrar sus perfiles dentro de la plataforma. La tabla `users` centraliza las credenciales de autenticación y el control de bloqueo por intentos fallidos de inicio de sesión. Los roles se registran en `user_roles`, cuya clave primaria compuesta (`user_id`, `role`) permite que un mismo usuario tenga a la vez el rol de transportista y el de emprendedor. Las sesiones se mantienen mediante `refresh_tokens`.

Los datos personales se almacenan en `person_identities`, donde el DNI y el teléfono se guardan cifrados; el hash del DNI es único para evitar registros duplicados y el estado KYC refleja el resultado de la validación de identidad. Cada intento de validación documental queda registrado en `identity_verifications`.

Dependiendo del rol, un usuario dispone de un registro en `carrier_profiles` o en `merchant_profiles`, ambos en relación uno a uno con `users`; el perfil de emprendedor incluye el RUC (único) y los datos del negocio. Los transportistas registran sus vehículos mediante la tabla `vehicles`, que almacena la placa (única) y las dimensiones y la capacidad de carga, y a sus conductores mediante `drivers`. Finalmente, `saved_addresses` guarda las direcciones frecuentes de cada usuario.

![Diagrama Entidad-Relación - IAM & Profiles](../assets/images/chapter4/database-design/trazza-er-diagram-iam-profiles.png)

**2. Matchmaking & Routing**

El Bounded Context **Matchmaking & Routing** almacena la información relacionada con la publicación de rutas de retorno, las solicitudes de envío y el proceso de negociación entre transportistas y emprendedores.

La tabla `return_routes` registra las rutas publicadas por los transportistas, con su origen, destino, fecha de salida y cantidad máxima de envíos, junto con el vehículo y, opcionalmente, el conductor asignado. Por su parte, `shipment_requests` almacena las solicitudes de transporte realizadas por los emprendedores, incluyendo la descripción, el peso y el volumen de la carga, los puntos de recojo y entrega, la ventana de recojo y, de ser el caso, el motivo de cancelación.

La relación entre una solicitud de envío y una ruta disponible se representa mediante `match_proposals`, donde se registra la tarifa propuesta, la moneda y el estado de la negociación. Existe una restricción de unicidad sobre el par (`shipment_request_id`, `return_route_id`) para evitar propuestas duplicadas. Asimismo, `messages` permite almacenar los mensajes intercambiados por los usuarios durante dicha negociación, indexados por propuesta y fecha de envío.

![Diagrama Entidad-Relación - Matchmaking & Routing](../assets/images/chapter4/database-design/trazza-er-diagram-matchmaking-routing.png)

**3. Service Execution & Monitoring**

El Bounded Context **Service Execution & Monitoring** almacena la información correspondiente a la ejecución y seguimiento de los servicios logísticos que han sido acordados entre los usuarios.

La tabla `trips` representa el viaje logístico generado a partir de una propuesta aceptada, por lo que mantiene una relación uno a uno con `match_proposals`. Cada viaje registra la tarifa acordada, su estado, el conductor asignado, los momentos de recojo, entrega y confirmación, la distancia total recorrida y, en caso de cancelación, quién la realizó y el motivo. Los cambios de estado quedan registrados en `trip_status_history`.

Durante la ejecución del servicio, `tracking_points` almacena los puntos de geolocalización registrados para el seguimiento del viaje, indicando la velocidad y si provienen del teléfono o de un dispositivo IoT. La tabla `deviation_alerts` registra las desviaciones detectadas respecto a la ruta esperada y su notificación y reconocimiento. Las incidencias reportadas durante el servicio se almacenan en `incidents`, y las evidencias que las respaldan en `incident_evidences`. Finalmente, `iot_devices` registra los dispositivos IoT y el vehículo al que se encuentran asignados en préstamo.

![Diagrama Entidad-Relación - Service Execution & Monitoring](../assets/images/chapter4/database-design/trazza-er-diagram-service-execution-monitoring.png)

**4. Loyalty & Reputation**

El Bounded Context **Loyalty & Reputation** gestiona la información utilizada para construir la reputación de los usuarios y el programa de lealtad dentro de Trazza.

La tabla `ratings` registra las calificaciones realizadas después de un viaje, identificando el servicio asociado, el usuario que realiza la calificación y el usuario evaluado. También almacena la puntuación, el comentario y la fecha en que fue registrada.

Cada usuario puede realizar como máximo una calificación por viaje, lo cual se garantiza mediante una restricción de unicidad sobre (`trip_id`, `rater_user_id`). Los valores correspondientes al promedio de calificaciones y a la cantidad de evaluaciones son calculados a partir de los registros existentes en `ratings`, permitiendo construir el `ReputationSummary` utilizado por la aplicación sin duplicar esta información en una tabla independiente.

Por su parte, `loyalty_point_entries` registra los movimientos de puntos de cada usuario, indicando la cantidad de puntos, el motivo y, cuando corresponde, el viaje que los originó. El saldo de puntos se obtiene sumando estos movimientos.

![Diagrama Entidad-Relación - Loyalty & Reputation](../assets/images/chapter4/database-design/trazza-er-diagram-loyalty-reputation.png)

**5. Payment & Billing**

El Bounded Context **Payment & Billing** almacena la información relacionada con las suscripciones de monitoreo y con la liquidación de los servicios logísticos realizados mediante Trazza.

La tabla `plans` define los planes disponibles, con su código, tipo de monitoreo, unidad y período de cobro, precio y rango de vehículos permitidos. Un usuario contrata un plan mediante `subscriptions`, donde se registran el estado, el período vigente y el identificador de la suscripción en la pasarela de pago. Los vehículos cubiertos por cada suscripción se registran en `subscription_vehicles`, y los cobros realizados en `subscription_payments`.

En cuanto a los servicios logísticos, `freight_settlements` registra la liquidación del flete de un viaje, con una relación uno a uno con `trips`. Almacena el monto, la fecha en que el emprendedor marca el pago como realizado, la fecha en que el transportista confirma su recepción y una referencia externa; el estado de la liquidación (pendiente, pagado o liquidado) se deriva de estas dos fechas y no se guarda como columna. Cuando un viaje se cancela, `cancellation_compensations` registra la compensación correspondiente, su monto y su estado.

![Diagrama Entidad-Relación - Payment & Billing](../assets/images/chapter4/database-design/trazza-er-diagram-payment-billing.png)

**Complete Trazza Database Diagram**

Finalmente, el diagrama completo de base de datos de Trazza integra las 29 tablas pertenecientes a todos los Bounded Contexts y permite visualizar las relaciones necesarias para soportar el flujo principal de la plataforma.

El flujo de información comienza con los usuarios y sus respectivos perfiles. Los transportistas pueden registrar vehículos y conductores, y publicar rutas de retorno, mientras que los emprendedores pueden registrar solicitudes de envío. Las coincidencias entre ambos elementos generan propuestas de negociación que, al ser aceptadas, permiten iniciar un viaje logístico.

Durante el viaje se registran datos de seguimiento, posibles desviaciones e incidencias. Una vez realizado el servicio, el sistema registra la liquidación del flete y permite que los participantes registren sus respectivas calificaciones y acumulen puntos de lealtad.

Esta organización mantiene una separación lógica entre los distintos dominios de Trazza y, al mismo tiempo, utiliza claves foráneas para conservar la integridad referencial entre los datos que participan en procesos que atraviesan más de un Bounded Context.

![Diagrama Entidad-Relación - Trazza](../assets/images/chapter4/database-design/trazza-er-diagram.png)

> *Fuente: Elaboración propia con PlantUML. Ver **Anexo G – Diagrama de Base de Datos Completo** para el diagrama en tamaño completo.*
