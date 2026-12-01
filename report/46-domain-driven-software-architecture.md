## 4.6. Domain-Driven Software Architecture

### 4.6.1. Design-Level Event Storming

El Design-Level Event Storming parte del Big Picture Event Storming (sección 2.4) y lo profundiza desde la perspectiva de Domain-Driven Design, modelando cómo operará el negocio con la plataforma Trazza en funcionamiento (To-Be). Para cada fase (Onboarding, Emparejamiento, Ejecución y monitoreo, y Cierre), el equipo tradujo los puntos de dolor del As-Is en comandos, eventos, políticas, read models y sistemas externos, para luego agrupar comandos y eventos en agregados y delimitar los Bounded Contexts. La sesión se realizó en FigJam, con [completar: número] integrantes, durante [completar: duración], el [completar: fecha].

![Design-Level Event Storming 1](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-1.png)
<p align="center"><em>Figura 4.6.1.1. Fases de Onboarding y Emparejamiento. Fuente: elaboración propia.</em></p>
<br>

![Design-Level Event Storming 2](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-2.png)
<p align="center"><em>Figura 4.6.1.2. Fases de Ejecución y monitoreo, y Cierre. Fuente: elaboración propia.</em></p>
<br>

![Design-Level Event Storming 3](../assets/images/chapter4/domain-drive-architecture/design-level-event-storming-3.png)
<p align="center"><em>Figura 4.6.1.3. Bounded Contexts de Trazza. Fuente: elaboración propia.</em></p>

> *Fuente: Elaboración propia. Ver **Anexo F – Event Storming Completo** para el tablero interactivo completo en Figma.*

A continuación se detallan las entidades principales de Trazza, organizadas por Bounded Context, distinguiendo cuáles actúan como Raíz de Agregado (Aggregate Root) y cuáles son entidades hijas o Value Objects asociados:

#### 1. Contexto: IAM & Profiles (Identity & Profile Management)
Gestiona el registro, la verificación de identidad y los perfiles de transportistas y emprendedores. Responde a la falta de verificación de actores identificada en el As-Is.
- **Usuario (Aggregate Root):** cuenta de acceso común a ambos roles. Su ciclo de vida pasa por los estados *Pendiente*, *Verificado* y *Bloqueado*. Value Objects: `Documento` (DNI) y `Rol` (Transportista o Emprendedor).
  - Comandos: *Registrar Cuenta*, *Validar DNI con RENIEC*. Eventos: *Transportista registrado*, *Emprendedor registrado*, *DNI validado*.
  - Reglas: el DNI debe contrastarse con el servicio externo de consulta de DNI; si no coincide o es marcado como inválido, se rechaza el registro y se notifica al usuario; de lo contrario, la cuenta queda bloqueada preventivamente.
- **PerfilTransportista (Aggregate Root):** datos operativos del transportista: zona base y preferencias de ruta. Referencia al `Usuario` por su identificador y a su flota.
- **Vehiculo (Aggregate Root de Flota):** unidad de transporte con placa, tipo y capacidad, y estado de disponibilidad. Se modela como raíz propia porque un transportista puede tener varias unidades y su capacidad cambia de forma independiente al perfil.
  - Comando: *Registrar Datos del Vehículo*. Evento: *Vehículo registrado*. Consulta: lista de vehículos actuales (panel de gestión de flota).
- **PerfilEmprendedor (Aggregate Root):** datos del negocio MYPE: nombre del emprendimiento, rubro y direcciones frecuentes de recojo. Referencia al `Usuario` por su identificador.

#### 2. Contexto: Matchmaking & Routing (Core Domain)
Es el contexto central de Trazza: resuelve el retorno sin carga conectando la capacidad disponible de los transportistas con la demanda de los emprendedores.
- **RutaRetorno (Aggregate Root):** oferta de capacidad del transportista para su viaje de regreso, con origen, destino, ventana horaria y capacidad disponible. Estados: *Publicada*, *Emparejada*, *Vencida*. Value Objects: `Ubicacion`, `VentanaHoraria` y `CapacidadDisponible`.
  - Comando: *Publicar Ruta de Retorno*. Evento: *Transporte disponible publicado*. Equivale al aggregate *Oferta* del tablero.
- **SolicitudEnvio (Aggregate Root):** demanda del emprendedor, con origen, destino, características de la carga y fecha requerida.
  - Comando: *Publicar solicitud de flete*. Evento: *Solicitud de Carga Publicada*. Regla: solo las cuentas verificadas pueden publicar cargas. Equivale al aggregate *Demanda* del tablero.
- **PropuestaMatch / Negociacion (Aggregate Root):** vincula una `RutaRetorno` con una `SolicitudEnvio` mediante sus identificadores y concentra el acuerdo. Contiene la ruta sugerida, la tarifa referencial (`Tarifa`, Value Object) y la aceptación de cada parte. Estados: *Sugerida*, *Aceptada por el transportista*, *Aceptada*, *Rechazada*, *Expirada*. Incluye la entidad hija `MensajeNegociacion`, que registra el chat integrado.
  - Comandos: *Ejecutar algoritmo de coincidencias*, *Asignar ruta óptima*, *Calcular tarifa referencial*, *Aceptar carga sugerida*, *Aceptar Propuesta de viaje*, *Habilitar chat integrado*.
  - Eventos: *Cliente encontrado*, *Ruta Asignada*, *Tarifa referencial calculada*, *Carga aceptada por el transportista*, *Transporte Aceptado*, *Canal de Comunicación aperturado*.
  - Reglas: la búsqueda se dispara por compatibilidad espacial; si no hay coincidencia en 45 minutos, se amplía la búsqueda y se avisa al transportista; el acuerdo requiere la aceptación de ambas partes. La tarifa referencial no reemplaza la negociación directa. Sistemas externos: motor de grafos y OSRM. Equivale al aggregate *Match* del tablero.

#### 3. Contexto: Service Execution & Monitoring (IoT & Tránsito)
Ejecuta el viaje y ofrece al emprendedor el seguimiento en tiempo real que hoy no existe.
- **ViajeLogistico / Shipment (Aggregate Root):** viaje originado en un acuerdo aceptado, con su estado (*Programado*, *Carga recogida*, *En ruta*, *Señal perdida*), la ruta planificada y la última ubicación reportada (`UbicacionGPS`, Value Object con marca de tiempo).
  - Comandos: *Confirmar Recojo de Carga*, *Iniciar Ruta*, *Actualizar Coordenadas IoT*, *Transmitir Ubicación en Tiempo Real*. Eventos: *Carga recogida*, *Viaje iniciado*, *Coordenada GPS Registrada*, *Ubicación actualizada en tiempo real*.
  - Reglas: al iniciar la ruta se abre una suscripción de telemetría con el dispositivo móvil; si la posición se desalinea de la ruta óptima, se emite un estado de desvío; si no se reciben coordenadas en cinco minutos, el viaje pasa a *Señal perdida*. Sistema externo: broker MQTT. Consultas: viaje activo del conductor y dashboard de monitoreo con la última coordenada.
- **Incidencia (Entidad hija dentro de ViajeLogistico):** registro de un desvío o de una señal perdida, con tipo, momento, ubicación y estado (*Abierta*, *Resuelta*). Se genera a partir de las políticas de monitoreo, y su hot spot son las zonas sin cobertura.

#### 4. Contexto: Payment & Billing (Pagos)
Procesa el cobro del servicio y formaliza la transacción, ante la incertidumbre sobre el pago señalada en el As-Is.
- **TransaccionPago (Aggregate Root):** operación económica de un viaje, con el monto del flete y la comisión de plataforma (`Dinero`, Value Object), el medio de pago vinculado y su estado (*Pendiente*, *Pagada*, *Fallida*). Registra la entrega y su confirmación.
  - Comandos: *Registrar Entrega de Carga*, *Confirmar Recepción Conforme*, *Procesar Pago*. Eventos: *Carga entregada*, *Entrega Confirmada*, *Pago Realizado*.
  - Reglas: la plataforma retiene su comisión al procesar el pago. Sistema externo: pasarela de pagos. Hot spots: riesgo de desintermediación y cómo evitar que se cancele el servicio para pagar en efectivo por fuera. Equivale al aggregate *Transacción* del tablero.
- **Comprobante (Aggregate Root):** documento fiscal asociado a una transacción, con tipo, numeración y estado de emisión. Se modela como raíz propia porque su ciclo de vida depende de un servicio externo y puede reintentarse sin afectar al pago.
  - Comando: *Emitir Comprobante*. Evento: *Recibo Generado*. Sistema externo: facturador.

#### 5. Contexto: Loyalty & Reputation (Calificaciones)
Construye la reputación de ambas partes, que hoy se transmite solo de boca en boca.
- **Calificacion (Aggregate Root):** valoración que un actor emite sobre el otro tras un servicio, con autor, destinatario, puntaje (`Puntaje`, Value Object) y comentario.
  - Comandos: *Calificar MYPE*, *Calificar Transportista*. Eventos: *Cliente Calificado*, *Conductor Calificado*.
  - Reglas: solo se puede calificar tras la entrega confirmada y el pago realizado, y cada parte emite una única calificación por viaje. Equivale al aggregate *Reseña* del tablero.


### 4.6.2. Software Architecture Context Diagram

A continuación se presenta el **Context Diagram** (Nivel 1), el cual ilustra de manera global la interacción de Trazza Platform con sus actores y sistemas externos. Los diagramas C4 de esta sección se elaboraron con Structurizr a partir del archivo `assets/diagram-as-code/diagrams-v2/trazza_workspace.dsl` (Structurizr DSL).

Los actores son el transportista (*Ground Freight Carrier*) y el emprendedor (*Small / Medium Entrepreneur*). Los sistemas externos son los servicios abiertos de OpenStreetMap que la plataforma usa desde el navegador: el servicio de teselas para los mapas, Nominatim para la búsqueda de direcciones y OSRM para el trazado de rutas por calles. La verificación de identidad con RENIEC, el cobro de las suscripciones y los dispositivos IoT están simulados dentro de la propia plataforma, por lo que no aparecen como sistemas externos. Trazza no procesa el pago del flete: el emprendedor lo registra y el transportista lo confirma.

![C4 Context Diagram](../assets/images/chapter4/domain-drive-architecture/SystemContext.png)

**Diagram key**
![C4 Context Diagram - Key](../assets/images/chapter4/domain-drive-architecture/SystemContext-key.png)


### 4.6.3. Software Architecture Container Diagrams

Haciendo un acercamiento, el **Container diagram** (Nivel 2) detalla las aplicaciones principales que conforman el sistema y cómo se comunican entre sí:

- **Landing Page:** sitio estático en HTML5, CSS3 y JavaScript, publicado en AWS Amplify Hosting.
- **Web Application:** SPA en Vue 3, JavaScript, Vite, PrimeVue (preset Material) y Leaflet, publicada en AWS Amplify Hosting. Consume la API con JSON sobre HTTPS y JWT, y llama desde el navegador a las teselas de OpenStreetMap, a Nominatim y a OSRM.
- **API Application:** RESTful Web Services en C# 14 con ASP.NET Core (.NET 10) y Entity Framework Core, publicados en Amazon EC2 detrás de Amazon CloudFront y documentados con OpenAPI (Swagger UI y Scalar).
- **Database:** MySQL 8 en Amazon RDS.

![C4 Container Diagram](../assets/images/chapter4/domain-drive-architecture/Containers.png)

**Diagram key**
![C4 Container Diagram - Key](../assets/images/chapter4/domain-drive-architecture/Containers-key.png)
### 4.6.4. Software Architecture Components Diagrams

A continuación se detalla la arquitectura interna de los dos contenedores principales de la plataforma Trazza, ilustrando cómo las responsabilidades se distribuyen a nivel de código fuente. En ambos contenedores hay un componente por bounded context (IAM & Profiles, Matchmaking & Routing, Service Execution & Monitoring, Payment & Billing y Loyalty & Reputation) y un Shared Kernel. En la API, los bounded contexts se comunican entre sí mediante fachadas de capa anticorrupción (ACL).

#### 4.6.4.1. Frontend Web Application Components

![C4 Component Diagram Frontend](../assets/images/chapter4/domain-drive-architecture/Components-WebApp.png)

**Diagram key**
![C4 Component Diagram Frontend](../assets/images/chapter4/domain-drive-architecture/Components-WebApp-key.png)
#### 4.6.4.2. API Application Components

![C4 Component Diagram API](../assets/images/chapter4/domain-drive-architecture/Components-API.png)

**Diagram key**
![C4 Component Diagram API - Key](../assets/images/chapter4/domain-drive-architecture/Components-API-key.png)

