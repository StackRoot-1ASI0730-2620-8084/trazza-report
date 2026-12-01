## 4.7. Software Object-Oriented Design

En esta sección se presenta el diseño orientado a objetos de Trazza, considerando los principios de Domain-Driven Design (DDD) definidos para la arquitectura del sistema. El diseño de clases representa las principales entidades, objetos de valor, enumeraciones, servicios y componentes de cada producto de software.

La estructura del diseño se organiza de acuerdo con los bounded contexts identificados para la plataforma: IAM & Profiles, Matchmaking & Routing, Service Execution & Monitoring, Loyalty & Reputation y Payment & Billing. Esta organización permite mantener separadas las responsabilidades de cada contexto y representar las relaciones existentes entre los principales elementos del dominio.

Asimismo, se presenta el Class Dictionary, donde se detallan los atributos, tipos de datos, métodos y responsabilidades de las principales clases del sistema.

### 4.7.1. Class Diagrams

Los diagramas se elaboraron con PlantUML (diagram-as-code) para los dos productos con diseño orientado a objetos: la Web Application y el Web Service. Cada uno incluye un diagrama general y un diagrama por bounded context.

#### Web Application

Desarrollada con Vue 3 y organizada en las capas Domain, Infrastructure, Application y Presentation.

**Diagrama general**

[![Class Diagram - Web Application](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-full.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-full.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-full.svg)

**IAM & Profiles**

Modela las entidades User, Vehicle, Driver y SavedAddress, con objetos de valor que validan correo, teléfono, DNI, RUC y placa. IamStore y FleetStore coordinan las vistas de autenticación, perfil y flota con IamApi.

[![Class Diagram - Web Application - IAM & Profiles](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-iam-profiles.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-iam-profiles.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-iam-profiles.svg)

**Matchmaking & Routing**

Modela ReturnRoute, ShipmentRequest, MatchProposal y Message, con sus estados como enumeraciones. MatchmakingStore centraliza la publicación de rutas y solicitudes, las propuestas y el chat.

[![Class Diagram - Web Application - Matchmaking & Routing](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-matchmaking-routing.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-matchmaking-routing.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-matchmaking-routing.svg)

**Service Execution & Monitoring**

Modela Trip, TrackingPoint, DeviationAlert, Incident e IotDevice. ExecutionStore gestiona el ciclo de vida del viaje, el seguimiento, las alertas y las incidencias.

[![Class Diagram - Web Application - Service Execution & Monitoring](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-service-execution-monitoring.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-service-execution-monitoring.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-service-execution-monitoring.svg)

**Loyalty & Reputation**

Modela Rating, LoyaltyAccount y LoyaltyEntry. ReputationStore gestiona las calificaciones y el canje de puntos.

[![Class Diagram - Web Application - Loyalty & Reputation](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-loyalty-reputation.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-loyalty-reputation.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-loyalty-reputation.svg)

**Payment & Billing**

Modela Plan, Subscription, FreightSettlement y CancellationCompensation. BillingStore gestiona las suscripciones, las liquidaciones de flete y las compensaciones.

[![Class Diagram - Web Application - Payment & Billing](../assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-payment-billing.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-payment-billing.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-application/class-diagram-web-application-payment-billing.svg)

#### Web Service

Desarrollado con ASP.NET Core. Los diagramas muestran las clases e interfaces principales de las capas Domain, Application e Interfaces: agregados, entidades, objetos de valor, enumeraciones, repositorios, servicios y controllers. Por legibilidad no se incluyen DTOs, comandos, consultas, eventos ni clases de infraestructura.

**Diagrama general**

[![Class Diagram - Web Service](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-full.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-full.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-full.svg)

**IAM & Profiles**

Contiene los agregados de cuenta, identidad, perfiles y flota (User, PersonIdentity, CarrierProfile, MerchantProfile, Vehicle, Driver, SavedAddress, IdentityVerification y RefreshToken), sus repositorios, los servicios de comandos y consultas, y los controllers.

[![Class Diagram - Web Service - IAM & Profiles](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-iam-profiles.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-iam-profiles.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-iam-profiles.svg)

**Matchmaking & Routing**

Contiene los agregados ReturnRoute, ShipmentRequest, MatchProposal y Message, sus objetos de valor, los repositorios, el servicio de dominio IRouteMatchingService, los servicios de comandos y consultas, y los controllers.

[![Class Diagram - Web Service - Matchmaking & Routing](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-matchmaking-routing.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-matchmaking-routing.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-matchmaking-routing.svg)

**Service Execution & Monitoring**

Contiene Trip con su historial de estados, TrackingPoint, DeviationAlert, Incident con sus evidencias e IotDevice, junto con sus repositorios, servicios y controllers.

[![Class Diagram - Web Service - Service Execution & Monitoring](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-service-execution-monitoring.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-service-execution-monitoring.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-service-execution-monitoring.svg)

**Loyalty & Reputation**

Contiene Rating y LoyaltyPointEntry, sus repositorios, los servicios de comandos y consultas, y los controllers de calificaciones y puntos.

[![Class Diagram - Web Service - Loyalty & Reputation](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-loyalty-reputation.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-loyalty-reputation.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-loyalty-reputation.svg)

**Payment & Billing**

Contiene Plan, Subscription con sus vehículos, SubscriptionPayment, FreightSettlement y CancellationCompensation, junto con sus repositorios, servicios y controllers.

[![Class Diagram - Web Service - Payment & Billing](../assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-payment-billing.png)](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-payment-billing.svg)

[Ver diagrama ampliado](https://raw.githubusercontent.com/StackRoot-1ASI0730-2620-8084/trazza-report/develop/assets/images/chapter4/software-object-oriented-design/web-service/class-diagram-web-service-payment-billing.svg)

### 4.7.2. Class Dictionary
A continuación se presenta el diccionario de clases en formato markdown, organizado por bounded context. Para cada clase se indican su capa y estereotipo, sus atributos con sus tipos y sus métodos con una breve descripción. Los constructores no se listan. Las clases son las de los diagramas de la Web Application de la sección 4.7.1 y coinciden con el código de `trazza-webapp`; los valores de las enumeraciones son los que devuelve la RESTful API.
 
#### IAM & Profiles Bounded Context
 
##### UserRole
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| CARRIER | string |
| MERCHANT | string |
| VALUES | string[] |
| _value | string |
| value | string |
| isCarrier | boolean |
| isMerchant | boolean |
 
##### User
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| email | string |
| roles | string[] |
| fullName | string |
| dniMasked | string |
| phone | string\|null |
| kycStatus | string\|null |
| carrierProfileId | string\|null |
| merchantProfile | object\|null |
| createdAt | string\|null |
| isCarrier | boolean |
| isMerchant | boolean |
| hasBothRoles | boolean |
| isIdentityValidated | boolean |
 
| Métodos | Descripción |
|---|---|
| `hasRole(role): boolean` | Indica si la cuenta tiene el rol indicado. |
 
##### Vehicle
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string\|null |
| plate | string |
| model | string |
| maxLoadKg | Number |
| cargoLengthM | Number |
| cargoWidthM | Number |
| cargoHeightM | Number |
| cargoVolumeM3 | Number |
| photoS3Key | string\|null |
| isActive | boolean |
| label | string |
 
##### Driver
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string\|null |
| fullName | string |
| sex | string\|null |
| experienceStars | Number |
| isActive | boolean |
 
##### SavedAddress
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string\|null |
| label | string |
| address | string |
| district | string\|null |
| latitude | Number\|null |
| longitude | Number\|null |
 
##### Email
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| PATTERN | RegExp |
| _value | string |
| value | string |
 
| Métodos | Descripción |
|---|---|
| `equals(other): boolean` | Compara dos correos ya normalizados. |
 
##### Phone
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| PATTERN | RegExp |
| _value | string |
| value | string |
| formatted | string |
 
##### Dni
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| PATTERN | RegExp |
| _value | string |
| value | string |
 
##### Ruc
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| PATTERN | RegExp |
| _value | string |
| value | string |
| isCompany | boolean |
 
##### LicensePlate
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| PATTERN | RegExp |
| _value | string |
| value | string |
 
| Métodos | Descripción |
|---|---|
| `equals(other): boolean` | Compara dos placas ya normalizadas. |
 
##### SignInCommand
 
*Capa: Domain · Estereotipo: command*
 
| Atributos | Tipos |
|---|---|
| _email | Email |
| _password | string |
| email | string |
| password | string |
 
##### SignUpCommand
 
*Capa: Domain · Estereotipo: command*
 
| Atributos | Tipos |
|---|---|
| MIN_PASSWORD_LENGTH | Number |
| _role | UserRole |
| _fullName | string |
| _businessName | string |
| _businessType | string |
| _email | Email |
| _phone | Phone |
| _dni | Dni |
| _ruc | Ruc\|null |
| _password | string |
| role | string |
| fullName | string |
| businessName | string |
| businessType | string |
| email | string |
| phone | string |
| dni | string |
| ruc | string\|null |
| password | string |
| isMerchant | boolean |
 
##### IamAssembler
 
*Capa: Infrastructure · Estereotipo: assembler*
 
| Métodos | Descripción |
|---|---|
| `toUser(resource): User` | Convierte la cuenta que devuelve la API (identidad y perfiles) en un `User`. |
| `toVehicle(resource): Vehicle` | Convierte un recurso de vehículo en un `Vehicle`. |
| `toVehicleResource(vehicle): object` | Convierte un `Vehicle` en el cuerpo que espera la API. |
| `toDriver(resource): Driver` | Convierte un recurso de conductor en un `Driver`. |
| `toDriverResource(driver): object` | Convierte un `Driver` en el cuerpo que espera la API. |
| `toSavedAddress(resource): SavedAddress` | Convierte un recurso de dirección en una `SavedAddress`. |
 
##### IamApi
 
*Capa: Infrastructure*
 
| Atributos | Tipos |
|---|---|
| vehicles | BaseEndpoint |
| drivers | BaseEndpoint |
| savedAddresses | BaseEndpoint |
 
| Métodos | Descripción |
|---|---|
| `signIn(signInCommand): Promise` | Inicia sesión y obtiene el access token, el refresh token y la cuenta. |
| `signUp(signUpCommand): Promise` | Registra una cuenta con el rol elegido y, si es emprendedor, su negocio. |
| `signOut(refreshToken): Promise` | Revoca el refresh token de la sesión. |
| `getMe(): Promise` | Obtiene la cuenta del usuario autenticado. |
| `updateIdentity(resource): Promise` | Actualiza el nombre y el teléfono. |
| `addRole(resource): Promise` | Agrega el rol de transportista o de emprendedor a la cuenta. |
| `updateMerchantProfile(resource): Promise` | Actualiza los datos del negocio. |
| `listIdentityVerifications(): Promise` | Obtiene las verificaciones de identidad enviadas. |
| `submitIdentityVerification(resource): Promise` | Envía la verificación de identidad (RENIEC simulado). |
 
##### sessionStorage
 
*Capa: Infrastructure · Estereotipo: storage*
 
| Atributos | Tipos |
|---|---|
| KEYS | object |
| listeners | Set |
| accessToken | string\|null |
| refreshToken | string\|null |
| user | object\|null |
| activeRole | string\|null |
 
| Métodos | Descripción |
|---|---|
| `save(session)` | Guarda los tokens y la cuenta al iniciar sesión. |
| `saveUser(user)` | Actualiza la cuenta guardada. |
| `clear()` | Borra la sesión local. |
| `onChange(listener)` | Registra una función que se llama cuando cambia la sesión. |
 
##### authenticationGuard
 
*Capa: Infrastructure · Estereotipo: guard*
 
| Métodos | Descripción |
|---|---|
| `authenticationGuard(to): object\|boolean` | Protege las rutas: exige sesión y que el rol activo esté permitido en la ruta. |
 
##### iamInterceptor
 
*Capa: Infrastructure · Estereotipo: interceptor*
 
| Métodos | Descripción |
|---|---|
| `iamInterceptor(config): AxiosRequestConfig` | Agrega el token JWT y el idioma (`Accept-Language`) a cada petición. |
 
##### IamStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| currentUser | User\|null |
| activeRole | string\|null |
| verifications | object[] |
| errors | Error[] |
| processing | boolean |
| isSignedIn | computed |
| roles | computed |
| currentRole | computed |
| currentUserId | computed |
| isCarrier | computed |
| isMerchant | computed |
 
| Métodos | Descripción |
|---|---|
| `signIn(signInCommand): Promise` | Inicia sesión y carga la cuenta en el estado. |
| `signUp(signUpCommand): Promise` | Registra la cuenta e inicia sesión. |
| `signOut()` | Cierra la sesión en la API y en el navegador. |
| `refreshAccount(): Promise` | Vuelve a cargar la cuenta desde la API. |
| `switchRole(role)` | Cambia el rol activo cuando la cuenta tiene los dos roles. |
| `updateIdentity(identity): Promise` | Actualiza el nombre y el teléfono. |
| `addRole(role, merchant): Promise` | Agrega un rol y lo deja como rol activo. |
| `updateMerchantProfile(business): Promise` | Actualiza los datos del negocio. |
| `fetchVerifications()` | Carga las verificaciones de identidad. |
| `submitVerification(documentFrontS3Key, documentBackS3Key): Promise` | Envía la verificación de identidad y recarga la cuenta. |
 
##### FleetStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| vehicles | Vehicle[] |
| drivers | Driver[] |
| savedAddresses | SavedAddress[] |
| loaded | boolean |
| activeVehicles | computed |
| activeDrivers | computed |
 
| Métodos | Descripción |
|---|---|
| `fetchFleet()` | Carga los vehículos y conductores del transportista. |
| `fetchSavedAddresses()` | Carga las direcciones guardadas. |
| `findVehicle(id): Vehicle\|null` | Busca un vehículo por su id. |
| `saveVehicle(vehicle): Promise` | Crea o actualiza un vehículo. |
| `deactivateVehicle(vehicle)` | Desactiva un vehículo. |
| `saveDriver(driver)` | Crea o actualiza un conductor. |
| `deactivateDriver(driver)` | Desactiva un conductor. |
| `createSavedAddress(savedAddress)` | Guarda una dirección elegida en el mapa. |
| `deleteSavedAddress(savedAddress)` | Elimina una dirección guardada. |
 
##### SignIn
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| router | Router |
| iamStore | IamStore |
| describeError | function |
| form | object |
| errorMessage | string |
 
| Métodos | Descripción |
|---|---|
| `performSignIn()` | Valida el formulario con `SignInCommand`, inicia sesión y abre el dashboard. |
 
##### SignUp
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| router | Router |
| route | Route |
| iamStore | IamStore |
| describeError | function |
| form | object |
| roles | object[] |
| errorMessage | string |
| isMerchant | computed |
 
| Métodos | Descripción |
|---|---|
| `performSignUp()` | Valida el formulario con `SignUpCommand`, registra la cuenta y abre el dashboard. |
 
##### Profile
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | IamStore |
| user | computed |
| identity | object |
| business | object |
| newMerchant | object |
 
| Métodos | Descripción |
|---|---|
| `fill()` | Copia los datos de la cuenta en los formularios. |
| `attempt(action, successKey)` | Ejecuta una acción del perfil y muestra el mensaje de éxito o de error. |
| `saveIdentity()` | Guarda el nombre y el teléfono. |
| `saveBusiness()` | Guarda los datos del negocio. |
| `addCarrierRole()` | Agrega el rol de transportista. |
| `addMerchantRole()` | Agrega el rol de emprendedor con los datos del negocio. |
| `verify()` | Envía la verificación de identidad. |
 
##### VehicleList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| confirm | function |
| store | FleetStore |
| dialog | boolean |
| editing | Vehicle |
 
| Métodos | Descripción |
|---|---|
| `open(vehicle)` | Abre el diálogo para crear o editar un vehículo. |
| `save()` | Guarda el vehículo del diálogo. |
| `deactivate(vehicle)` | Pide confirmación y desactiva el vehículo. |
 
##### DriverList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| store | FleetStore |
| dialog | boolean |
| editing | Driver |
| sexOptions | object[] |
 
| Métodos | Descripción |
|---|---|
| `open(driver)` | Abre el diálogo para crear o editar un conductor. |
| `save()` | Guarda el conductor del diálogo. |
| `deactivate(driver)` | Desactiva el conductor. |
 
##### SavedAddressList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| store | FleetStore |
| dialog | boolean |
| form | object |
 
| Métodos | Descripción |
|---|---|
| `open()` | Abre el diálogo para agregar una dirección. |
| `save()` | Guarda la dirección elegida en el mapa. |
| `remove(address)` | Elimina la dirección. |
 
#### Matchmaking & Routing Bounded Context
 
##### Place
 
*Capa: Domain · Estereotipo: value object*
 
| Atributos | Tipos |
|---|---|
| address | string |
| latitude | Number\|null |
| longitude | Number\|null |
 
##### ReturnRoute
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| MAX_SHIPMENTS | Number |
| id | string |
| origin | Place |
| destination | Place |
| departureAt | string |
| maxShipments | Number |
| status | ReturnRouteStatus |
| vehicle | Vehicle |
| driverId | string\|null |
| driverName | string\|null |
| acceptedShipments | Number |
| availableWeightKg | Number |
| availableVolumeM3 | Number |
| pendingProposals | Number |
| createdAt | string\|null |
| label | string |
| isOpen | boolean |
| isClosed | boolean |
| freeSlots | Number |
 
##### ShipmentRequest
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| description | string |
| weightKg | Number |
| volumeM3 | Number |
| pickup | Place |
| delivery | Place |
| pickupFrom | string |
| pickupUntil | string |
| status | ShipmentRequestStatus |
| merchantName | string |
| pendingProposals | Number |
| cancellationReason | string\|null |
| cancelledAt | string\|null |
| createdAt | string\|null |
| label | string |
| isOpen | boolean |
 
##### MatchProposal
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| offeredRate | Number |
| currency | string |
| status | MatchProposalStatus |
| respondedAt | string\|null |
| createdAt | string\|null |
| route | ReturnRoute |
| shipment | ShipmentRequest |
| carrier | object\|null |
| merchant | object\|null |
| tripId | string\|null |
| isPending | boolean |
| isAccepted | boolean |
| chatOpen | boolean |
 
##### Message
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| senderId | Number |
| senderName | string |
| isMine | boolean |
| content | string |
| sentAt | string |
| readAt | string\|null |
 
##### ReturnRouteStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PUBLISHED | Ruta de retorno publicada y disponible para recibir cargas. |
| FULL | La ruta ya no tiene capacidad disponible. |
| IN_PROGRESS | El viaje de la ruta está en curso. |
| COMPLETED | La ruta terminó. |
| CANCELLED | El transportista canceló la ruta. |
 
##### ShipmentRequestStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| OPEN | Solicitud publicada y en espera de un transportista. |
| MATCHED | La solicitud tiene una propuesta aceptada. |
| IN_TRANSIT | La carga está en camino. |
| DELIVERED | La carga fue entregada. |
| CANCELLED | El emprendedor canceló la solicitud. |
 
##### MatchProposalStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PENDING | Oferta enviada, en espera de respuesta. |
| ACCEPTED | La contraparte aceptó la oferta y se creó el viaje. |
| REJECTED | La contraparte rechazó la oferta. |
| EXPIRED | La oferta venció sin respuesta. |
| CANCELLED | Quien envió la oferta la retiró. |
 
##### CreateReturnRouteCommand
 
*Capa: Domain · Estereotipo: command*
 
| Atributos | Tipos |
|---|---|
| vehicleId | string |
| driverId | string\|null |
| origin | object |
| destination | object |
| departureAt | string |
| maxShipments | Number |
 
##### CreateShipmentRequestCommand
 
*Capa: Domain · Estereotipo: command*
 
| Atributos | Tipos |
|---|---|
| description | string |
| weightKg | Number |
| volumeM3 | Number |
| pickup | object |
| delivery | object |
| pickupFrom | string |
| pickupUntil | string |
 
##### CreateMatchProposalCommand
 
*Capa: Domain · Estereotipo: command*
 
| Atributos | Tipos |
|---|---|
| shipmentRequestId | string |
| returnRouteId | string |
| offeredRate | Number |
| currency | string |
 
##### MatchmakingAssembler
 
*Capa: Infrastructure · Estereotipo: assembler*
 
| Métodos | Descripción |
|---|---|
| `toRoute(resource, context): ReturnRoute` | Convierte un recurso de ruta en un `ReturnRoute`, con sus propuestas. |
| `toShipment(resource, pendingProposals): ShipmentRequest` | Convierte un recurso de solicitud en un `ShipmentRequest`, con sus propuestas pendientes. |
| `toProposal(resource, route, shipment): MatchProposal` | Convierte un recurso de propuesta en un `MatchProposal` con su ruta y su solicitud. |
| `toMessage(resource, mySenderId): Message` | Convierte un recurso de mensaje en un `Message` e indica si es propio. |
| `toRouteResource(command): object` | Convierte el comando de ruta en el cuerpo que espera la API. |
| `toShipmentResource(command): object` | Convierte el comando de solicitud en el cuerpo que espera la API. |
| `toProposalResource(command): object` | Convierte el comando de oferta en el cuerpo que espera la API. |
 
##### MatchmakingApi
 
*Capa: Infrastructure*
 
| Atributos | Tipos |
|---|---|
| returnRoutesPath | string |
| shipmentRequestsPath | string |
| matchProposalsPath | string |
 
| Métodos | Descripción |
|---|---|
| `listMyRoutes(): Promise` | Obtiene las rutas de retorno del transportista. |
| `getRoute(id): Promise` | Obtiene una ruta de retorno. |
| `createRoute(resource): Promise` | Publica una ruta de retorno. |
| `cancelRoute(id): Promise` | Cancela una ruta de retorno. |
| `suggestShipments(routeId): Promise` | Obtiene las solicitudes compatibles con una ruta (ventana de recojo y distancia). |
| `listMyShipments(): Promise` | Obtiene las solicitudes del emprendedor. |
| `listOpenShipments(): Promise` | Obtiene las solicitudes abiertas. |
| `getShipment(id): Promise` | Obtiene una solicitud de flete. |
| `createShipment(resource): Promise` | Publica una solicitud de flete. |
| `cancelShipment(id, reason): Promise` | Cancela una solicitud con un motivo. |
| `suggestRoutes(shipmentId): Promise` | Obtiene las rutas compatibles con una solicitud. |
| `listProposals(): Promise` | Obtiene las propuestas del usuario. |
| `getProposal(id): Promise` | Obtiene una propuesta. |
| `createProposal(resource): Promise` | Envía una oferta con su tarifa. |
| `respondProposal(id, action): Promise` | Acepta, rechaza o retira una propuesta. |
| `listMessages(proposalId): Promise` | Obtiene el chat de una propuesta. |
| `sendMessage(proposalId, content): Promise` | Envía un mensaje en el chat de una propuesta. |
 
##### MatchmakingStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| myRoutes | ReturnRoute[] |
| myShipments | ShipmentRequest[] |
| openShipments | ShipmentRequest[] |
| proposals | MatchProposal[] |
| loaded | boolean |
| openRoutes | computed |
| pendingProposals | computed |
 
| Métodos | Descripción |
|---|---|
| `fetchAll(role)` | Carga los datos del rol activo. |
| `fetchCarrierData()` | Carga las rutas del transportista y las solicitudes abiertas. |
| `fetchMerchantData()` | Carga las solicitudes del emprendedor. |
| `fetchProposals()` | Carga las propuestas y las rutas y solicitudes que les faltan. |
| `getRoute(id): ReturnRoute` | Obtiene una ruta y la guarda en el estado. |
| `createRoute(command): ReturnRoute` | Publica una ruta y la agrega al estado. |
| `cancelRoute(route)` | Cancela una ruta y actualiza el estado. |
| `suggestShipments(routeId): ShipmentRequest[]` | Obtiene las solicitudes compatibles con una ruta. |
| `createShipment(command): ShipmentRequest` | Publica una solicitud y la agrega al estado. |
| `cancelShipment(shipment, reason)` | Cancela una solicitud y actualiza el estado. |
| `suggestRoutes(shipmentId): ReturnRoute[]` | Obtiene las rutas compatibles con una solicitud. |
| `getProposal(id): MatchProposal` | Obtiene una propuesta con su ruta y su solicitud. |
| `createProposal(command): MatchProposal` | Envía una oferta y la agrega al estado. |
| `respondProposal(proposal, action): MatchProposal` | Acepta, rechaza o retira una propuesta pendiente. |
| `listMessages(proposalId): Message[]` | Obtiene los mensajes del chat. |
| `sendMessage(proposalId, content): Message` | Envía un mensaje en el chat. |
 
##### OfferDialog
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| emits | update:visible, created |
| t | function |
| locale | Ref |
| store | MatchmakingStore |
| visible | boolean |
| shipment | ShipmentRequest\|null |
| routes | ReturnRoute[] |
| routeId | string\|null |
| selectedRouteId | string\|null |
| rate | Number\|null |
| sending | boolean |
| routeOptions | computed |
 
| Métodos | Descripción |
|---|---|
| `submit()` | Valida la oferta y la envía. |
 
##### ChatPanel
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | MatchmakingStore |
| proposalId | string |
| open | boolean |
| counterpart | string |
| list | Ref |
| messages | Message[] |
| draft | string |
 
| Métodos | Descripción |
|---|---|
| `scrollDown()` | Desplaza el chat al último mensaje. |
| `load()` | Carga los mensajes de la propuesta. |
| `send()` | Envía el mensaje escrito. |
 
##### ReturnRouteList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| confirm | function |
| store | MatchmakingStore |
 
| Métodos | Descripción |
|---|---|
| `cancel(route)` | Cancela la ruta elegida. |
 
##### ReturnRouteForm
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| router | Router |
| route | Route |
| store | MatchmakingStore |
| fleet | FleetStore |
| form | object |
| vehicleOptions | computed |
| driverOptions | computed |
| slotOptions | Number[] |
 
| Métodos | Descripción |
|---|---|
| `submit()` | Valida el formulario y publica la ruta. |
 
##### RouteSuggestions
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| route | Route |
| currentRoute | Route |
| store | MatchmakingStore |
| suggestions | ShipmentRequest[] |
| loading | boolean |
| offerVisible | boolean |
| selected | ShipmentRequest\|null |
| stops | computed |
 
| Métodos | Descripción |
|---|---|
| `load()` | Carga las solicitudes compatibles con la ruta. |
| `offer(shipment)` | Abre el diálogo de oferta para una solicitud. |
 
##### OpenShipments
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | MatchmakingStore |
| offerVisible | boolean |
| selected | ShipmentRequest\|null |
| loading | boolean |
 
| Métodos | Descripción |
|---|---|
| `offer(shipment)` | Abre el diálogo de oferta para una solicitud abierta. |
 
##### ShipmentRequestList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| store | MatchmakingStore |
| loading | boolean |
| cancelVisible | boolean |
| cancelReason | string |
| target | ShipmentRequest\|null |
| suggestionsVisible | boolean |
| suggestions | ReturnRoute[] |
 
| Métodos | Descripción |
|---|---|
| `askCancel(shipment)` | Abre el diálogo para cancelar la solicitud. |
| `cancel()` | Cancela la solicitud con el motivo ingresado. |
| `showSuggestions(shipment)` | Muestra las rutas compatibles con la solicitud. |
 
##### ShipmentRequestForm
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| router | Router |
| store | MatchmakingStore |
| fleet | FleetStore |
| form | object |
 
| Métodos | Descripción |
|---|---|
| `submit()` | Valida el formulario y publica la solicitud. |
 
##### ProposalList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| store | MatchmakingStore |
| iam | IamStore |
| loading | boolean |
 
| Métodos | Descripción |
|---|---|
| `counterpart(proposal): object` | Devuelve la contraparte de la propuesta según el rol activo. |
| `open(proposal)` | Abre el detalle de la propuesta. |
 
##### ProposalDetail
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| currentRoute | Route |
| confirm | function |
| store | MatchmakingStore |
| iam | IamStore |
| proposal | MatchProposal |
| busy | boolean |
| stops | computed |
| counterpart | computed |
 
| Métodos | Descripción |
|---|---|
| `run(action)` | Responde la propuesta y, si se acepta, abre el viaje creado. |
| `ask(action, severity)` | Pide confirmación antes de responder la propuesta. |
 
#### Service Execution & Monitoring Bounded Context
 
##### TripStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| SCHEDULED | Viaje creado al aceptar la propuesta, aún sin recojo. |
| PICKED_UP | El transportista recogió la carga. |
| IN_TRANSIT | La carga está en camino y se reciben puntos GPS. |
| DELIVERED | El transportista registró la entrega. |
| CONFIRMED | El emprendedor confirmó la recepción. |
| CANCELLED | Viaje cancelado. |
 
##### TrackingSource
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PHONE | Posición enviada desde el teléfono del conductor. |
| IOT | Posición enviada por el dispositivo IoT (simulado) del vehículo. |
 
##### IncidentType
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| DAMAGED | Mercadería dañada. |
| INCOMPLETE | Entrega incompleta. |
| DELAY | Retraso en el viaje. |
| OTHER | Otro tipo de incidencia. |
 
##### IncidentStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| OPEN | Incidencia reportada. |
| IN_REVIEW | Incidencia en revisión. |
| RESOLVED | Incidencia resuelta con una resolución registrada. |
 
##### IotDeviceStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| AVAILABLE | Dispositivo en stock, sin asignar. |
| LOANED | Dispositivo prestado a un vehículo por un plan con IoT. |
| MAINTENANCE | Dispositivo en mantenimiento. |
| RETIRED | Dispositivo dado de baja. |
 
##### Trip
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| ACTIVE_STATUSES | string[] |
| id | string |
| status | TripStatus |
| myRole | string |
| agreedRate | Number |
| currency | string |
| matchProposalId | string |
| returnRouteId | string |
| shipmentRequestId | string |
| description | string |
| weightKg | Number |
| volumeM3 | Number |
| origin | object |
| destination | object |
| pickup | object |
| delivery | object |
| departureAt | string |
| carrier | object |
| merchant | object |
| vehicle | object |
| driverId | string\|null |
| driverName | string\|null |
| lastPoint | TrackingPoint\|null |
| openAlerts | Number |
| totalDistanceKm | Number\|null |
| pickedUpAt | string\|null |
| deliveredAt | string\|null |
| confirmedAt | string\|null |
| cancelledAt | string\|null |
| cancellationReason | string\|null |
| createdAt | string |
| label | string |
| isCarrier | boolean |
| isMerchant | boolean |
| isActive | boolean |
| isClosed | boolean |
| canPickUp | boolean |
| canDeliver | boolean |
| canConfirm | boolean |
| canCancel | boolean |
| canTrack | boolean |
| counterpart | object |
 
##### TrackingPoint
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| latitude | Number |
| longitude | Number |
| speedKmh | Number\|null |
| source | TrackingSource |
| recordedAt | string |
 
##### DeviationAlert
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| latitude | Number |
| longitude | Number |
| deviationKm | Number |
| detectedAt | string |
| acknowledgedAt | string\|null |
| isOpen | boolean |
 
##### Incident
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| TYPES | string[] |
| id | string |
| type | IncidentType |
| description | string |
| status | IncidentStatus |
| resolution | string\|null |
| reportedAt | string |
| resolvedAt | string\|null |
| evidences | object[] |
| isResolved | boolean |
 
##### IotDevice
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| serialNumber | string |
| status | IotDeviceStatus |
| vehicleId | string\|null |
| vehiclePlate | string\|null |
| loanedAt | string\|null |
 
##### ExecutionApi
 
*Capa: Infrastructure*
 
| Atributos | Tipos |
|---|---|
| tripsPath | string |
| iotDevicesPath | string |
 
| Métodos | Descripción |
|---|---|
| `listTrips(): Promise` | Obtiene los viajes del usuario. |
| `getTrip(id): Promise` | Obtiene un viaje. |
| `getHistory(id): Promise` | Obtiene el historial de estados del viaje. |
| `assignDriver(id, driverId): Promise` | Asigna un conductor al viaje. |
| `runAction(id, action): Promise` | Avanza el viaje (recojo, entrega o confirmación). |
| `cancel(id, reason): Promise` | Cancela el viaje con un motivo. |
| `listTrackingPoints(id): Promise` | Obtiene los puntos GPS del viaje. |
| `recordTrackingPoint(id, point): Promise` | Registra un punto GPS del teléfono o del IoT simulado. |
| `listAlerts(id): Promise` | Obtiene las alertas de desvío del viaje. |
| `acknowledgeAlert(id, alertId): Promise` | Marca una alerta de desvío como revisada. |
| `listIncidents(id): Promise` | Obtiene las incidencias del viaje. |
| `reportIncident(id, resource): Promise` | Reporta una incidencia. |
| `addEvidence(id, incidentId, s3Key): Promise` | Agrega una evidencia (enlace) a una incidencia. |
| `resolveIncident(id, incidentId, resolution): Promise` | Resuelve una incidencia. |
| `listIotDevices(): Promise` | Obtiene los dispositivos IoT asignados a la flota. |
 
##### ExecutionStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| trips | Trip[] |
| iotDevices | IotDevice[] |
| loaded | boolean |
| activeTrips | computed |
| openAlerts | computed |
 
| Métodos | Descripción |
|---|---|
| `fetchTrips()` | Carga los viajes. |
| `getTrip(id): Trip` | Obtiene un viaje y lo guarda en el estado. |
| `getHistory(id): object[]` | Obtiene el historial de estados. |
| `assignDriver(trip, driverId): Trip` | Asigna un conductor al viaje. |
| `runAction(trip, action): Trip` | Avanza el viaje y actualiza el estado. |
| `cancelTrip(trip, reason): Trip` | Cancela el viaje y actualiza el estado. |
| `listTrackingPoints(tripId): TrackingPoint[]` | Obtiene los puntos GPS. |
| `recordTrackingPoint(tripId, point): object` | Envía una posición y devuelve el punto, la alerta de desvío si se generó y el estado del viaje. |
| `listAlerts(tripId): DeviationAlert[]` | Obtiene las alertas de desvío. |
| `acknowledgeAlert(tripId, alertId)` | Marca una alerta como revisada. |
| `listIncidents(tripId): Incident[]` | Obtiene las incidencias. |
| `reportIncident(tripId, incident): Incident` | Reporta una incidencia. |
| `addEvidence(tripId, incidentId, link)` | Agrega un enlace como evidencia (el prototipo no guarda archivos). |
| `resolveIncident(tripId, incidentId, resolution): Incident` | Resuelve una incidencia. |
| `fetchIotDevices()` | Carga los dispositivos IoT. |
 
##### IncidentPanel
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | ExecutionStore |
| tripId | string |
| canReport | boolean |
| incidents | Incident[] |
| reportVisible | boolean |
| form | object |
| evidenceKey | object |
| resolution | object |
| typeOptions | object[] |
 
| Métodos | Descripción |
|---|---|
| `isLink(value): boolean` | Indica si la evidencia es un enlace. |
| `load()` | Carga las incidencias del viaje. |
| `report()` | Reporta la incidencia del formulario. |
| `addEvidence(incident)` | Agrega un enlace de evidencia a la incidencia. |
| `resolve(incident)` | Resuelve la incidencia con la resolución ingresada. |
 
##### TripList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| store | ExecutionStore |
| loading | boolean |
| filter | string |
| filters | computed |
| trips | computed |
 
| Métodos | Descripción |
|---|---|
| `open(trip)` | Abre el detalle del viaje. |
 
##### TripDetail
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| currentRoute | Route |
| confirm | function |
| store | ExecutionStore |
| fleet | FleetStore |
| reputation | ReputationStore |
| trip | Trip |
| track | TrackingPoint[] |
| alerts | DeviationAlert[] |
| history | object[] |
| busy | boolean |
| sharing | boolean |
| cancelVisible | boolean |
| cancelReason | string |
| ratingVisible | boolean |
| tripId | computed |
| stops | computed |
| openAlerts | computed |
| canRate | computed |
| driverOptions | computed |
| lostProfitWarning | computed |
 
| Métodos | Descripción |
|---|---|
| `load()` | Carga el viaje, su historial, sus puntos GPS y sus alertas. |
| `run(action)` | Avanza el viaje y recarga el detalle. |
| `ask(action)` | Pide confirmación antes de avanzar el viaje. |
| `cancel()` | Cancela el viaje con el motivo ingresado. |
| `assignDriver(driverId)` | Asigna el conductor elegido. |
| `acknowledge(alert)` | Marca una alerta de desvío como revisada. |
| `toggleSharing()` | Inicia o detiene el envío de la ubicación del teléfono. |
| `stopSharing()` | Detiene el envío de la ubicación. |
 
##### IotDeviceList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | ExecutionStore |
| loading | boolean |
 
##### GpsSimulator
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| store | ExecutionStore |
| tripId | string\|null |
| source | string |
| intervalSeconds | Number |
| stepsPerLeg | Number |
| deviate | boolean |
| running | boolean |
| track | TrackingPoint[] |
| alerts | DeviationAlert[] |
| log | object[] |
| trips | computed |
| trip | computed |
| stops | computed |
| sourceOptions | computed |
 
| Métodos | Descripción |
|---|---|
| `interpolate(points, steps): object[]` | Genera puntos intermedios entre los puntos de la ruta. |
| `addLog(text, isAlert)` | Agrega una línea al registro de la simulación. |
| `loadTrips()` | Carga los viajes en curso del transportista. |
| `loadTrack()` | Calcula la ruta por calles (OSRM) del viaje elegido. |
| `start()` | Inicia el envío periódico de puntos desde el teléfono o el IoT simulado. |
| `sendNext()` | Envía el siguiente punto de la ruta. |
| `stop(message)` | Detiene la simulación. |
 
#### Loyalty & Reputation Bounded Context
 
##### LoyaltyReason
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| TRIP_COMPLETED | Puntos por un viaje completado. |
| RATING_GIVEN | Puntos por calificar a la contraparte. |
| REDEMPTION | Canje de puntos (movimiento negativo). |
| ADJUSTMENT | Ajuste manual del saldo. |
 
##### Rating
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| MIN_SCORE | Number |
| MAX_SCORE | Number |
| id | string |
| tripId | string |
| counterpartId | string |
| counterpartName | string |
| score | Number |
| comment | string\|null |
| createdAt | string |
 
##### LoyaltyEntry
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| points | Number |
| reason | LoyaltyReason |
| createdAt | string |
 
##### LoyaltyAccount
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| balance | Number |
| entries | LoyaltyEntry[] |
 
##### ReputationApi
 
*Capa: Infrastructure*
 
| Atributos | Tipos |
|---|---|
| ratingsPath | string |
| loyaltyPath | string |
 
| Métodos | Descripción |
|---|---|
| `rate(resource): Promise` | Registra una calificación. |
| `listReceived(): Promise` | Obtiene las calificaciones recibidas. |
| `listGiven(): Promise` | Obtiene las calificaciones dadas. |
| `getSummary(userId): Promise` | Obtiene el promedio y la cantidad de calificaciones de un usuario. |
| `getPoints(): Promise` | Obtiene el saldo y los movimientos de puntos. |
| `redeem(points): Promise` | Canjea puntos de fidelidad. |
 
##### ReputationStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| received | Rating[] |
| given | Rating[] |
| loyalty | LoyaltyAccount |
| loaded | boolean |
| averageScore | computed |
 
| Métodos | Descripción |
|---|---|
| `fetchRatings()` | Carga las calificaciones recibidas y dadas. |
| `fetchLoyalty()` | Carga la cuenta de puntos. |
| `hasRated(tripId): boolean` | Indica si el usuario ya calificó el viaje. |
| `rateTrip(rating): Rating` | Califica a la contraparte del viaje. |
| `redeemPoints(points)` | Canjea puntos y recarga la cuenta. |
 
##### RatingDialog
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| emits | update:visible, rated |
| t | function |
| store | ReputationStore |
| visible | boolean |
| tripId | string\|null |
| counterpartName | string |
| score | Number |
| comment | string |
| sending | boolean |
 
| Métodos | Descripción |
|---|---|
| `submit()` | Envía la calificación del viaje. |
 
##### RatingList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | ReputationStore |
 
##### LoyaltyPoints
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| store | ReputationStore |
| points | Number\|null |
 
| Métodos | Descripción |
|---|---|
| `redeem()` | Canjea la cantidad de puntos ingresada. |
 
#### Payment & Billing Bounded Context
 
##### MonitoringType
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| ROUTE | Plan con seguimiento GPS desde el teléfono del conductor. |
| IOT_CARGO | Plan con dispositivo IoT asignado al vehículo. |
| FULL | Paquete de flota con seguimiento completo. |
 
##### PricingUnit
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PER_VEHICLE | El precio se multiplica por la cantidad de vehículos. |
| PACKAGE | Precio único por el paquete, dentro del rango de vehículos permitido. |
 
##### BillingPeriod
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| MONTHLY | Cobro mensual. |
 
##### SubscriptionStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| ACTIVE | Suscripción vigente. |
| PAST_DUE | Período vencido sin renovar. |
| CANCELLED | Suscripción cancelada. |
 
##### SettlementStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PENDING | Viaje completado; el emprendedor aún no registra el pago. |
| MARKED_PAID | El emprendedor registró el pago externo del flete. |
| SETTLED | El transportista confirmó la recepción del pago. |
 
##### CompensationStatus
 
*Capa: Domain · Estereotipo: enum*
 
| Valores | Descripción |
|---|---|
| PENDING | Compensación generada por una cancelación en ruta. |
| PAID_EXTERNALLY | El transportista confirma que recibió la compensación. |
| WAIVED | El transportista renuncia a la compensación. |
| DISPUTED | El emprendedor disputa la compensación. |
 
##### Plan
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| code | string |
| name | string |
| monitoringType | MonitoringType |
| pricingUnit | PricingUnit |
| price | Number |
| currency | string |
| billingPeriod | BillingPeriod |
| minVehicles | Number |
| maxVehicles | Number\|null |
| includesIotDevice | boolean |
| isPackage | boolean |
 
| Métodos | Descripción |
|---|---|
| `acceptsVehicleCount(count): boolean` | Indica si la cantidad de vehículos está dentro del rango del plan. |
| `priceFor(count): Number` | Calcula el precio: precio único si es paquete o precio por vehículo multiplicado por la cantidad. |
 
##### Subscription
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| id | string |
| plan | Plan |
| status | SubscriptionStatus |
| currentPeriodStart | string |
| currentPeriodEnd | string |
| monthlyAmount | Number |
| vehicles | object[] |
| payments | object[] |
| cancelledAt | string\|null |
| createdAt | string |
| isCancelled | boolean |
 
##### FreightSettlement
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| trip | object |
| myRole | string |
| amount | Number |
| currency | string |
| status | SettlementStatus |
| merchantMarkedPaidAt | string\|null |
| carrierConfirmedAt | string\|null |
| externalReference | string\|null |
| canMarkPaid | boolean |
| canConfirm | boolean |
 
##### CancellationCompensation
 
*Capa: Domain · Estereotipo: entity*
 
| Atributos | Tipos |
|---|---|
| trip | object |
| myRole | string |
| amount | Number |
| currency | string |
| status | CompensationStatus |
| createdAt | string |
| settledAt | string\|null |
| isOpen | boolean |
| canSettle | boolean |
| canDispute | boolean |
 
##### BillingApi
 
*Capa: Infrastructure*
 
| Atributos | Tipos |
|---|---|
| plansPath | string |
| subscriptionsPath | string |
| settlementsPath | string |
| compensationsPath | string |
 
| Métodos | Descripción |
|---|---|
| `listPlans(): Promise` | Obtiene el catálogo de planes. |
| `listSubscriptions(): Promise` | Obtiene las suscripciones del transportista. |
| `subscribe(planCode, vehicleIds): Promise` | Crea una suscripción al plan para los vehículos elegidos (pago simulado). |
| `renew(id): Promise` | Renueva la suscripción por un nuevo período. |
| `cancelSubscription(id): Promise` | Cancela la suscripción. |
| `listSettlements(): Promise` | Obtiene las liquidaciones de flete del usuario. |
| `markPaid(tripId, externalReference): Promise` | Registra que el emprendedor pagó el flete fuera de la plataforma. |
| `confirmSettlement(tripId): Promise` | Registra que el transportista recibió el pago. |
| `listCompensations(): Promise` | Obtiene las compensaciones por cancelación. |
| `updateCompensation(tripId, action): Promise` | Liquida, condona o disputa una compensación. |
 
##### BillingStore
 
*Capa: Application · Estereotipo: store*
 
| Atributos | Tipos |
|---|---|
| plans | Plan[] |
| subscriptions | Subscription[] |
| settlements | FreightSettlement[] |
| compensations | CancellationCompensation[] |
 
| Métodos | Descripción |
|---|---|
| `fetchPlans()` | Carga los planes. |
| `fetchSubscriptions()` | Carga las suscripciones. |
| `subscribe(plan, vehicleIds): Subscription` | Contrata un plan y agrega la suscripción al estado. |
| `renew(subscription)` | Renueva una suscripción y actualiza el estado. |
| `cancelSubscription(subscription)` | Cancela una suscripción y actualiza el estado. |
| `fetchSettlements()` | Carga las liquidaciones de flete y las compensaciones. |
| `markPaid(settlement, externalReference)` | Marca el flete como pagado con una referencia opcional. |
| `confirmSettlement(settlement)` | Confirma la recepción del pago del flete. |
| `updateCompensation(compensation, action)` | Aplica la acción elegida sobre una compensación. |
 
##### PlanList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| router | Router |
| store | BillingStore |
| fleet | FleetStore |
| dialogVisible | boolean |
| plan | Plan\|null |
| vehicleIds | string[] |
| sending | boolean |
| vehicleOptions | computed |
| total | computed |
| validCount | computed |
 
| Métodos | Descripción |
|---|---|
| `rangeText(plan): string` | Describe el rango de vehículos que acepta el plan. |
| `choose(selected)` | Abre el diálogo para elegir los vehículos del plan. |
| `subscribe()` | Contrata el plan con los vehículos seleccionados. |
 
##### SubscriptionList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| confirm | function |
| store | BillingStore |
 
| Métodos | Descripción |
|---|---|
| `renew(subscription)` | Renueva la suscripción. |
| `cancel(subscription)` | Pide confirmación y cancela la suscripción. |
 
##### SettlementList
 
*Capa: Presentation · Estereotipo: component*
 
| Atributos | Tipos |
|---|---|
| t | function |
| locale | Ref |
| router | Router |
| store | BillingStore |
| payVisible | boolean |
| reference | string |
| target | FreightSettlement\|null |
 
| Métodos | Descripción |
|---|---|
| `askPaid(settlement)` | Abre el diálogo para registrar el pago del flete. |
| `markPaid()` | Registra el pago con la referencia ingresada. |
| `confirmReceived(settlement)` | Confirma que el transportista recibió el pago. |
| `compensate(compensation, action)` | Liquida, condona o disputa una compensación. |
| `openTrip(trip)` | Abre el detalle del viaje. |
