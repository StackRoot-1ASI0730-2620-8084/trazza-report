## 5.1. Software Configuration Management

En esta sección el equipo StackRoot establece las decisiones y convenciones que permiten mantener la consistencia de Trazza durante todo su ciclo de vida. Se describen las herramientas que utiliza cada integrante para colaborar, la organización de los repositorios en GitHub, el flujo de trabajo GitFlow, las convenciones de versionamiento y de mensajes de commit, las guías de estilo de cada lenguaje y la configuración de despliegue de los productos digitales de la solución: Landing Page, Frontend Web Application y RESTful Web Services.

### 5.1.1. Software Development Environment Configuration

A continuación se presentan los productos de software que utiliza el equipo, agrupados por tipo de actividad. Para cada producto se indica el propósito de uso dentro del proyecto y la ruta de referencia (productos SaaS) o la ruta de descarga (productos que se instalan en el computador de cada integrante). La selección respeta las restricciones tecnológicas establecidas para el proyecto.

#### Project Management

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| JetBrains YouTrack | Tablero ágil del Sprint 1 (To-do / In-Process / To-Review / Done) y seguimiento de las tareas asignadas a cada integrante. | SaaS | [https://trazza.youtrack.cloud](https://trazza.youtrack.cloud/agiles/204-1/current) |
| Trello | Tablero ágil de los Sprints 2, 3 y 4 (To-do / In-Process / To-Review / Done) y seguimiento de las tareas de cada integrante. | SaaS | [https://trello.com](https://trello.com) |
| GitHub (Organization) | Organización `StackRoot-1ASI0730-2620-8084`, que agrupa los repositorios del proyecto y la gestión de Pull Requests y revisiones de código. | SaaS | [https://github.com/StackRoot-1ASI0730-2620-8084](https://github.com/StackRoot-1ASI0730-2620-8084) |
| Microsoft Teams | Reuniones de Sprint Planning, Review y Retrospective del Sprint 1. | SaaS / Desktop | [https://teams.microsoft.com](https://teams.microsoft.com) |
| Discord · Google Meet | Reuniones de Sprint Planning, Review y Retrospective y coordinación diaria del equipo desde el Sprint 2. | SaaS / Desktop | [https://discord.com](https://discord.com) · [https://meet.google.com](https://meet.google.com) |

#### Requirements Management

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| JetBrains YouTrack · Trello | Registro de Epics y User Stories, estimación en Story Points (escala Fibonacci) y priorización del Product Backlog en el tablero de cada Sprint. | SaaS | [https://trazza.youtrack.cloud](https://trazza.youtrack.cloud/agiles/204-1/current) · [https://trello.com](https://trello.com) |
| Gherkin | Lenguaje para redactar los criterios de aceptación de cada User Story bajo la estructura Given / When / Then. | Especificación | [https://cucumber.io/docs/gherkin/reference/](https://cucumber.io/docs/gherkin/reference/) |
| GitHub Markdown | Documentación versionada de requisitos y del Project Report bajo el enfoque document as code. | SaaS | [https://docs.github.com/en/get-started/writing-on-github](https://docs.github.com/en/get-started/writing-on-github) |

#### Product UX/UI Design

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| UXPressia | Elaboración de User Personas, Empathy Maps, User Journey Maps e Impact Maps. | SaaS | [https://uxpressia.com](https://uxpressia.com) |
| Figma | Diseño de Wireframes, Mock-ups y Prototypes del Landing Page y de la Web Application (Desktop y Mobile). | SaaS | [https://www.figma.com](https://www.figma.com) |
| FigJam | Elaboración del EventStorming, Wireflow Diagrams y User Flow Diagrams. | SaaS | [https://www.figma.com/figjam/](https://www.figma.com/figjam/) |
| Material Design 3 | Lenguaje de diseño base para la interfaz del Landing Page y de la Web Application. | Guía | [https://m3.material.io](https://m3.material.io) |

#### Software Architecture & Design

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| Structurizr DSL | Diagramas como código del C4 Model (Context, Container, Component y Deployment). El workspace `trazza_workspace.dsl` se versiona en `assets/diagram-as-code/diagrams-v2` del repositorio del informe. | Open source | [https://structurizr.com](https://structurizr.com) |
| PlantUML | Diagramas como código de los Class Diagrams por bounded context y del Database Diagram (ERD). Los archivos `.puml` se versionan en `assets/diagram-as-code`. | Open source | [https://plantuml.com](https://plantuml.com) |
| JetBrains WebStorm / Visual Studio Code + extensión PlantUML | Edición y previsualización local de los diagramas `.puml`. | Desktop | [https://plugins.jetbrains.com/plugin/7017-plantuml-integration](https://plugins.jetbrains.com/plugin/7017-plantuml-integration) |

#### Software Development

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| Git | Sistema de control de versiones distribuido utilizado por todos los integrantes. | Desktop | [https://git-scm.com/downloads](https://git-scm.com/downloads) |
| JetBrains WebStorm | IDE para el desarrollo del Landing Page (HTML5, CSS3, JavaScript) y de la Frontend Web Application (Vue). | Desktop | [https://www.jetbrains.com/webstorm/download/](https://www.jetbrains.com/webstorm/download/) |
| Visual Studio Code | Editor alternativo para el Landing Page, la Web Application y los archivos Markdown del informe. | Desktop | [https://code.visualstudio.com/download](https://code.visualstudio.com/download) |
| Node.js (LTS) + npm | Entorno de ejecución y gestor de paquetes para construir la Web Application con Vite. | Desktop | [https://nodejs.org/en/download](https://nodejs.org/en/download) |
| Vue 3 + Vite | Framework y herramienta de construcción de la Frontend Web Application. | Biblioteca | [https://vuejs.org](https://vuejs.org) |
| PrimeVue | Biblioteca de componentes de UI para la Web Application, con el preset Material de `@primeuix/themes` adaptado a los colores de Trazza. | Biblioteca | [https://primevue.org](https://primevue.org) |
| Vue Router · Vue Reactivity · Vue I18n | Navegación entre vistas, stores reactivos por bounded context (composables con `reactive`/`ref`, sin Pinia) e internacionalización (`en-US` por defecto, `es-419`). | Biblioteca | [https://router.vuejs.org](https://router.vuejs.org) · [https://vuejs.org](https://vuejs.org) · [https://vue-i18n.intlify.dev](https://vue-i18n.intlify.dev) |
| Leaflet · OpenStreetMap · Nominatim · OSRM | Mapas interactivos con teselas de OpenStreetMap para selección de coordenadas, visualización de corredores y monitoreo GPS en vivo; búsqueda de direcciones con Nominatim y trazado de rutas por calles con OSRM. | Biblioteca | [https://leafletjs.com](https://leafletjs.com) |
| Axios | Cliente HTTP con interceptores JWT para consumir el Fake API (Sprint 2) y la RESTful API en producción (Sprint 3). | Biblioteca | [https://axios-http.com](https://axios-http.com) |
| json-server | Fake API basado en un archivo `db.json`, utilizado durante el Sprint 2 antes de la integración con los Web Services en ASP.NET Core. | Biblioteca | [https://github.com/typicode/json-server](https://github.com/typicode/json-server) |
| JetBrains Rider | IDE para el desarrollo de la RESTful API en C# 14 con ASP.NET Core (.NET 10) y Entity Framework Core. | Desktop | [https://www.jetbrains.com/rider/download/](https://www.jetbrains.com/rider/download/) |
| .NET 10 SDK | SDK para compilar y ejecutar los Web Services en ASP.NET Core (`Trazza.Platform`). | Desktop | [https://dotnet.microsoft.com/en-us/download](https://dotnet.microsoft.com/en-us/download) |
| Cortex.Mediator · Scalar.AspNetCore · Swashbuckle.AspNetCore.SwaggerUI · BCrypt.Net-Next | Mediador in-process con comportamientos de pipeline CQRS, documentación interactiva OpenAPI (Scalar y Swagger UI) y hash de contraseñas. | Biblioteca | [https://www.nuget.org](https://www.nuget.org) |
| MySQL Server 8 + MySQL Workbench | Motor de base de datos relacional (`trazza_database`) y herramienta de administración y consultas. | Desktop | [https://dev.mysql.com/downloads/](https://dev.mysql.com/downloads/) |

#### Software Testing

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| xUnit · Microsoft.AspNetCore.Mvc.Testing · EF Core InMemory | Proyecto `Trazza.Platform.Tests`: pruebas unitarias del dominio y pruebas de aceptación de la API con `WebApplicationFactory`, sobre una base de datos en memoria (no requieren la instancia RDS). Se ejecutan con `dotnet test`. | Biblioteca | [https://xunit.net](https://xunit.net) · [https://learn.microsoft.com/en-us/aspnet/core/test/integration-tests](https://learn.microsoft.com/en-us/aspnet/core/test/integration-tests) |
| Scalar / Swagger UI (OpenAPI Specification) | Documentación interactiva y prueba manual de los endpoints de la RESTful API en `/scalar/v1`, `/swagger` y `/openapi/v1.json`. | Biblioteca | [https://scalar.com](https://scalar.com) · [https://swagger.io/tools/swagger-ui/](https://swagger.io/tools/swagger-ui/) |
| Chrome DevTools | Pruebas de responsive design (Desktop 1280 px / Mobile 390 px), revisión de atributos ARIA y depuración de llamadas HTTP. | Desktop | [https://developer.chrome.com/docs/devtools](https://developer.chrome.com/docs/devtools) |
| Lighthouse | Auditoría de accesibilidad, rendimiento y SEO del Landing Page y la Web Application. | Desktop | [https://developer.chrome.com/docs/lighthouse](https://developer.chrome.com/docs/lighthouse) |

El proyecto `Trazza.Platform.Tests` agrupa 25 pruebas automatizadas que se ejecutan con `dotnet test`:

* **Pruebas unitarias del dominio**: ciclo de vida de `MatchProposal` (aceptar, rechazar, cancelar) y validación de los value objects (`Dni`, `Ruc`, `EmailAddress`, `LicensePlate`, `Money`, `GeoLocation`, incluida la distancia Haversine).
* **Pruebas de aceptación de la API**: levantan la aplicación con `WebApplicationFactory` y una base de datos en memoria, y comprueban la publicación de `/openapi/v1.json`, la disponibilidad de Swagger UI y Scalar, la respuesta `401` de un endpoint protegido sin token y los mensajes de error localizados en `en-US` y `es-419`.

#### Software Deployment

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| AWS Amplify Hosting · AWS CLI | Hosting del Landing Page y de la Frontend Web Application. Las apps de Amplify no están conectadas a GitHub: cada versión de `main` se publica manualmente subiendo un archivo `.zip` con AWS CLI. | SaaS (Cloud) | [https://aws.amazon.com/amplify/hosting/](https://aws.amazon.com/amplify/hosting/) |
| AWS EC2 · Amazon CloudFront | Ejecución de la RESTful API (`Trazza.Platform`) como servicio systemd en AWS EC2 y distribución HTTPS mediante Amazon CloudFront. | SaaS (Cloud) | [https://aws.amazon.com/ec2/](https://aws.amazon.com/ec2/) · [https://aws.amazon.com/cloudfront/](https://aws.amazon.com/cloudfront/) |
| Amazon RDS for MySQL | Instancia administrada de base de datos relacional MySQL 8 (`trazza_database`) consumida por los Web Services en producción. | SaaS (Cloud) | [https://aws.amazon.com/rds/mysql/](https://aws.amazon.com/rds/mysql/) |

#### Software Documentation

| Producto | Propósito en el proyecto | Tipo | Ruta |
| :--- | :--- | :--- | :--- |
| GitHub (trazza-report) | Redacción y control de versiones del Project Report en Markdown. | SaaS | [https://github.com/StackRoot-1ASI0730-2620-8084/trazza-report](https://github.com/StackRoot-1ASI0730-2620-8084/trazza-report) |
| Microsoft Stream · YouTube | Publicación de los videos de exposición, entrevistas de validación, navegación por Sprint, *Video About-the-Product* y *Video About-the-Team*. | SaaS | [https://www.microsoft.com/microsoft-365/microsoft-stream](https://www.microsoft.com/microsoft-365/microsoft-stream) · [https://www.youtube.com](https://www.youtube.com) |
| OpenAPI 3.1 + Scalar + Swagger UI | Documentación interactiva de los Web Services generada desde el proyecto ASP.NET Core. | Especificación | [https://swagger.io/specification/](https://swagger.io/specification/) |

### 5.1.2. Source Code Management

El equipo utiliza GitHub como plataforma y sistema de control de versiones. Todos los repositorios pertenecen a la organización `StackRoot-1ASI0730-2620-8084`, y cada producto digital tiene un repositorio independiente, lo que permite que cada uno tenga su propio historial, su propia configuración de despliegue y sus propias versiones.

| Producto | Repositorio | Contenido |
| :--- | :--- | :--- |
| Project Report | [https://github.com/StackRoot-1ASI0730-2620-8084/trazza-report](https://github.com/StackRoot-1ASI0730-2620-8084/trazza-report) | Informe en Markdown, imágenes y diagramas como código (`.puml` y `.dsl`). |
| Landing Page | [https://github.com/StackRoot-1ASI0730-2620-8084/trazza-website](https://github.com/StackRoot-1ASI0730-2620-8084/trazza-website) | Sitio estático en HTML5, CSS3 y JavaScript con i18n (`en-US` / `es-419`), páginas legales y enlaces directos a la Web Application. |
| Frontend Web Application | [https://github.com/StackRoot-1ASI0730-2620-8084/trazza-webapp](https://github.com/StackRoot-1ASI0730-2620-8084/trazza-webapp) | Aplicación Vue 3 + PrimeVue + Leaflet organizada por bounded context (`iam`, `matchmaking`, `execution`, `billing`, `reputation`, `shared`). |
| Web Services (RESTful API) | [https://github.com/StackRoot-1ASI0730-2620-8084/trazza-platform](https://github.com/StackRoot-1ASI0730-2620-8084/trazza-platform) | Proyecto ASP.NET Core (.NET 10, C# 14) + Entity Framework Core (MySQL 8), arquitectura DDD/CQRS, documentación OpenAPI (Scalar y Swagger UI), pruebas xUnit y herramientas de simulación GPS. |

#### GitFlow Workflow

El equipo aplica el modelo de ramificación GitFlow propuesto por Vincent Driessen en A successful Git branching model. Este modelo separa el trabajo en progreso de las versiones estables y define el camino que recorre cada cambio hasta llegar a producción.

**Main branches**

| Rama | Propósito | Regla |
| :--- | :--- | :--- |
| `main` | Contiene únicamente versiones estables y desplegadas. Cada versión de `main` es la que se publica en AWS. | Solo recibe merges desde `release/*` o `hotfix/*`, y cada merge se etiqueta con su versión (`vX.Y.Z`). |
| `develop` | Rama de integración en la que se consolidan las funcionalidades terminadas antes de un release. | Recibe merges desde `feature/*` mediante Pull Request revisado por al menos un integrante. |

**Supporting branches**

| Tipo | Se crea desde | Se integra en | Convención de nombre | Ejemplos |
| :--- | :--- | :--- | :--- | :--- |
| Feature | `develop` | `develop` | `feature/<user-story-id>-<short-description>` en kebab-case e inglés. Para tareas sin User Story se usa el nombre del aspecto. | `feature/us03-sign-in`, `feature/us08-publish-return-route`, `feature/i18n-language-switch` |
| Release | `develop` | `main` y `develop` | `release/v<MAJOR>.<MINOR>.<PATCH>` | `release/v2.1.0`, `release/v1.1.0` |
| Hotfix | `main` | `main` y `develop` | `hotfix/v<MAJOR>.<MINOR>.<PATCH>-<short-description>` | `hotfix/v1.1.1-mobile-menu-overflow` |

En el repositorio del informe se aplica la misma estrategia: cada sección del informe se trabaja en una rama `feature/<número-de-sección>-<nombre>` (por ejemplo `feature/44-web-applications-ux-ui-design` o `feature/51-software-configuration-management`) y se integra a `develop` mediante Pull Request.

#### Semantic Versioning

Los releases de cada producto se nombran con Semantic Versioning 2.0.0 (`MAJOR.MINOR.PATCH`):

* **MAJOR**: cambios incompatibles con la versión anterior (por ejemplo, un cambio en el contrato de la API).
* **MINOR**: nuevas funcionalidades compatibles con la versión anterior.
* **PATCH**: corrección de errores que no altera la funcionalidad.

Cada release se marca con un tag `vX.Y.Z` sobre `main` y se publica como GitHub Release. La siguiente tabla resume los tags existentes en cada repositorio. Las versiones previas del Landing Page (Sprints 1 y 2) y la primera versión de la Web Application sobre el Fake API (Sprint 2) se publicaron desde `main` sin tag.

| Producto | Tag | Fecha | Alcance |
| :--- | :--- | :--- | :--- |
| Landing Page (`trazza-website`) | `v1.0.0` | 27/11/2026 | Versión consolidada del Landing Page: selector EN / ES, precios de los planes, testimonios y enlaces de registro e inicio de sesión por rol hacia la Web Application en producción. |
| Landing Page (`trazza-website`) | `v1.1.0` | 29/11/2026 | Páginas de Términos y Condiciones y Política de Privacidad enlazadas desde el pie de página, e idiomas `en-US` (por defecto) y `es-419`. |
| Frontend Web Application (`trazza-webapp`) | `v2.0.0` | 27/11/2026 | Versión integrada con los RESTful Web Services (`Trazza.Platform`): autenticación JWT con refresh token, verificación de identidad (RENIEC simulado), mapas con Leaflet, búsqueda de direcciones con Nominatim, rutas por calles con OSRM, compatibilidad por corredor, chat de negociación, GPS en vivo (teléfono o IoT simulado), alertas de desvío, incidencias, planes y suscripciones, liquidaciones de flete, compensaciones, calificaciones y puntos de fidelidad. |
| Frontend Web Application (`trazza-webapp`) | `v2.1.0` | 29/11/2026 | Preset Material de PrimeVue con los colores de Trazza, idiomas `en-US` / `es-419` (también en el encabezado `Accept-Language`), pie de página con enlaces legales y meta tags de SEO. |
| RESTful Web Services (`trazza-platform`) | `v1.0.0` | 13/11/2026 | Primera versión de los Web Services en ASP.NET Core (.NET 10, C# 14) y Entity Framework Core sobre MySQL 8 (AWS RDS), con los cinco Bounded Contexts y Shared Kernel, CQRS con Cortex.Mediator, respuestas RFC 9457 `ProblemDetails`, i18n y documentación OpenAPI en Scalar (`/scalar/v1`). |
| RESTful Web Services (`trazza-platform`) | `v2.0.0` | 27/11/2026 | Dispositivos IoT simulados sembrados al iniciar, fuente GPS por teléfono o IoT y endpoints que consume la Web Application `v2.0.0`. |
| RESTful Web Services (`trazza-platform`) | `v2.1.0` | 29/11/2026 | Versión en producción: Swagger UI en `/swagger` junto a Scalar, culturas `en-US` / `es-419` y proyecto de pruebas `Trazza.Platform.Tests` (xUnit). |

Las versiones `v1.1.0` del Landing Page, `v2.1.0` de la Web Application y `v2.1.0` de los Web Services se desplegaron en producción el 29/11/2026.

#### Conventional Commits

Los mensajes de commit siguen la especificación Conventional Commits 1.0.0, con el mensaje redactado en inglés y en modo imperativo:

```text
<type>(<optional scope>): <short description>

<optional body: qué cambió y por qué>

<optional footer: Refs #issue / BREAKING CHANGE>
```

| Tipo | Uso |
| :--- | :--- |
| `feat` | Nueva funcionalidad (User Story o task). |
| `fix` | Corrección de un error. |
| `docs` | Cambios en el informe o en la documentación. |
| `style` | Cambios de formato que no afectan la lógica. |
| `refactor` | Mejora interna del código sin cambiar su comportamiento. |
| `test` | Creación o modificación de pruebas. |
| `chore` | Configuración, dependencias o tareas de mantenimiento. |

Ejemplos tomados del historial del proyecto:

* `feat: make the EN | ES language switch translate the site` (`trazza-website`)
* `feat: link landing CTAs to web app` (`trazza-website`)
* `feat(iam): authenticate against platform api with jwt` (`trazza-webapp`)
* `feat(reputation): add rating and loyalty points translations` (`trazza-webapp`)
* `feat(infrastructure): implement IAM infrastructure services and persistence` (`trazza-platform`)
* `feat: implement execution controllers, resources, and context facades` (`trazza-platform`)
* `docs(chapter4): update web application ux ui design` (`trazza-report`)

### 5.1.3. Source Code Style Guide & Conventions

En todos los productos de la solución se utiliza el **inglés** para nombrar archivos, carpetas, variables, funciones, clases, componentes, tablas, columnas, endpoints y mensajes de commit. Los textos que ve el usuario se manejan con i18n (`en-US` por defecto y `es-419`). A continuación se indican las guías adoptadas por lenguaje.

**HTML5**

Referencias: [W3Schools HTML Style Guide and Coding Conventions](https://www.w3schools.com/html/html5_syntax.asp) y [Google HTML/CSS Style Guide](https://google.github.io/styleguide/htmlcssguide.html).

* Declarar `<!DOCTYPE html>` y el atributo `lang` en la etiqueta `<html>` (`lang="en-US"` por defecto).
* Elementos y atributos en minúsculas, valores de atributos entre comillas dobles e indentación de 2 espacios.
* Uso de etiquetas semánticas (`header`, `nav`, `main`, `section`, `footer`).
* Todas las imágenes incluyen `alt`, y los controles sin texto visible incluyen `aria-label` (a11y).
* Los textos traducibles se marcan con `data-i18n`, por ejemplo `<a href="#plans" data-i18n="nav.plans">Plans</a>`.

**CSS3**

Referencias: [Google HTML/CSS Style Guide](https://google.github.io/styleguide/htmlcssguide.html).

* Clases e IDs en kebab-case y con nombres que describen su función (`.split-media`, `#how-it-works`).
* Colores, tipografía y espaciados definidos como variables en `:root` (por ejemplo `--color-primary: #0037B0`).
* Sin estilos en línea; enfoque mobile first con media queries para tablet y desktop.

**JavaScript**

Referencias: [Google JavaScript Style Guide](https://google.github.io/styleguide/jsguide.html), [MDN JavaScript guidelines](https://developer.mozilla.org/en-US/docs/MDN/Writing_guidelines/Writing_style_guide/Code_style_guide/JavaScript) y [W3Schools JavaScript Style Guide](https://www.w3schools.com/js/js_conventions.asp).

* `const` por defecto, `let` solo cuando la variable se reasigna; no se usa `var`.
* camelCase para variables y funciones (`applyLanguage`, `returnRoutes`), PascalCase para clases y UPPER_SNAKE_CASE para constantes (`STORAGE_KEY`).
* Punto y coma al final de cada sentencia, comillas simples y funciones flecha en callbacks.
* Uso de `async/await` para operaciones asíncronas.

**Vue Framework**

Referencia: [Vue Style Guide](https://vuejs.org/style-guide/) (reglas de prioridad A y B).

* Componentes en PascalCase y con nombres de más de una palabra (`ReturnRouteForm.vue`, `ShipmentHistoryTable.vue`).
* Composition API con `<script setup>` y props declaradas con tipo.
* Estructura de carpetas por bounded context: `src/iam`, `src/matchmaking`, `src/execution`, `src/billing`, `src/reputation`, `src/shared`, y dentro de cada uno `domain/model`, `application`, `infrastructure` y `presentation`.
* Componentes de PrimeVue para la UI; textos de la interfaz siempre a través de `$t('key')` (Vue I18n).

**C# y ASP.NET Core**

Referencias: [C# Coding Conventions](https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/coding-style/coding-conventions) y [Microsoft ASP.NET Core Coding Guidelines](https://github.com/dotnet/aspnetcore/wiki/Engineering-guidelines#coding-guidelines).

* PascalCase para clases, métodos y propiedades públicas (`ReturnRoute`, `GetByCarrierIdAsync`); camelCase para variables locales y parámetros; prefijo `_` para campos privados y prefijo `I` para interfaces (`IReturnRouteRepository`).
* Una clase por archivo, sufijo `Async` en métodos asíncronos y uso de inyección de dependencias.
* Organización por bounded context (`Iam`, `Matchmaking`, `Execution`, `Billing`, `Reputation`, `Shared`) con capas `Domain`, `Application`, `Infrastructure` e `Interfaces` (controllers REST en plural y kebab-case, por ejemplo `/api/v1/return-routes`).
* Endpoints documentados con OpenAPI 3.1 y expuestos de forma interactiva mediante Scalar (`/scalar/v1`) y Swagger UI (`/swagger`).
* Pruebas en el proyecto `Trazza.Platform.Tests` (xUnit), con clases nombradas por el sujeto de prueba y el sufijo `Tests` (`MatchProposalTests`) y métodos que describen el escenario y el resultado esperado (`Accept_PendingProposal_MarksItAccepted`).

**Gherkin**

Referencia: [Gherkin Conventions for Readable Specifications](https://specflow.org/gherkin/gherkin-conventions-for-readable-specifications/).

* Palabras clave `Feature`, `Scenario`, `Given`, `When`, `Then`, `And`.
* Un solo `When` por escenario y escenarios con nombres que describen el comportamiento esperado.
* Uso de `Examples` en tablas cuando un escenario se repite con distintos datos.

### 5.1.4. Software Deployment Configuration

La solución Trazza se compone de tres productos digitales desplegados de forma independiente en Amazon Web Services (AWS). La siguiente tabla resume la configuración vigente en producción al 29/11/2026.

| Producto | Repositorio / rama | Tecnología | Servicio de despliegue | URL pública |
| :--- | :--- | :--- | :--- | :--- |
| Landing Page (`v1.1.0`) | `trazza-website` / `main` | HTML5, CSS3, JavaScript | AWS Amplify Hosting | [https://main.d2c543oob0ogxp.amplifyapp.com](https://main.d2c543oob0ogxp.amplifyapp.com) |
| Frontend Web Application (`v2.1.0`) | `trazza-webapp` / `main` | Vue 3, Vite, PrimeVue, Leaflet, Vue Router, Vue I18n | AWS Amplify Hosting | [https://main.d32sst26l9v5eu.amplifyapp.com](https://main.d32sst26l9v5eu.amplifyapp.com) |
| RESTful Web Services (`v2.1.0`) | `trazza-platform` / `main` | ASP.NET Core (.NET 10), C# 14, EF Core, Cortex.Mediator | AWS EC2 (servicio systemd) + Amazon CloudFront | [https://d3mwl1okiudzcg.cloudfront.net/api/v1](https://d3mwl1okiudzcg.cloudfront.net/api/v1) |
| Documentación OpenAPI (Scalar y Swagger UI) | `trazza-platform` / `main` | Microsoft.AspNetCore.OpenApi + Scalar.AspNetCore + Swashbuckle.AspNetCore.SwaggerUI | AWS EC2 + Amazon CloudFront | [https://d3mwl1okiudzcg.cloudfront.net/scalar/v1](https://d3mwl1okiudzcg.cloudfront.net/scalar/v1) · [https://d3mwl1okiudzcg.cloudfront.net/swagger](https://d3mwl1okiudzcg.cloudfront.net/swagger) |
| Base de datos relacional | — | MySQL 8 (`trazza_database`) | Amazon RDS for MySQL | Instancia privada vinculada a AWS EC2 |

Las dos aplicaciones de AWS Amplify Hosting no están conectadas a GitHub, por lo que no hay despliegue automático: cada versión etiquetada en `main` se publica manualmente con AWS CLI. Ningún secreto se guarda en los repositorios.

#### Landing Page (AWS Amplify Hosting)

1. Crear en AWS Amplify la aplicación `trazza-landingpage-webapp` con despliegue manual (sin repositorio conectado) y la rama `main`.
2. Desde el tag a publicar, generar el paquete del sitio estático con `git archive --format=zip -o site.zip HEAD`. No requiere comando de build.
3. Ejecutar `aws amplify create-deployment --app-id d2c543oob0ogxp --branch-name main`, subir `site.zip` a la URL firmada que devuelve el comando y ejecutar `aws amplify start-deployment` con el `jobId` recibido.
4. Amplify publica el sitio en `https://main.d2c543oob0ogxp.amplifyapp.com` con HTTPS.

#### Frontend Web Application (AWS Amplify Hosting)

1. Crear en AWS Amplify la aplicación `trazza-frontend-webapp` con despliegue manual y la rama `main`.
2. Configurar en `.env.production` la URL pública de los RESTful Web Services (`VITE_TRAZZA_PLATFORM_API_URL="https://d3mwl1okiudzcg.cloudfront.net/api/v1"`), las rutas de cada bounded context y la URL del Landing Page para el pie de página legal (`VITE_LANDING_PAGE_URL`).
3. Construir la aplicación con `npm ci` y `npx vite build --mode production`, y comprimir el contenido de `dist/` en un archivo `.zip`.
4. Agregar la regla *Rewrites and redirects* para que Vue Router resuelva cualquier ruta de cliente al recargar:

| Source address | Target address | Type |
| :--- | :--- | :--- |
| `</^[^.]+$\|\.(?!(css\|gif\|ico\|jpg\|js\|png\|txt\|svg\|woff\|woff2\|ttf\|map\|json\|webp)$)([^.]+$)/>` | `/index.html` | `200 (Rewrite)` |

5. Publicar el `.zip` con `aws amplify create-deployment` y `aws amplify start-deployment` (app `d32sst26l9v5eu`). La aplicación queda disponible en `https://main.d32sst26l9v5eu.amplifyapp.com`.

#### RESTful Web Services y Base de Datos (AWS EC2 + Amazon RDS + Amazon CloudFront)

1. Aprovisionar una instancia de **Amazon RDS for MySQL 8** con el esquema `trazza_database` y configurar su Security Group para permitir tráfico en el puerto `3306` solo desde la instancia EC2 de la API.
2. Publicar la API como binario autocontenido para Linux: `dotnet publish Trazza.Platform -c Release -r linux-x64 --self-contained`.
3. Copiar el paquete a la instancia **AWS EC2** (Amazon Linux 2023) en `/opt/trazza-api`, conservando la versión anterior en `/opt/trazza-api.prev` para poder volver atrás.
4. Ejecutar la API como servicio **systemd** `trazza-api` con el usuario `trazza`, sobre Kestrel en el puerto `8080`. Las credenciales de producción (`DATABASE_URL`, `DATABASE_USER`, `DATABASE_PASSWORD`, `DATABASE_SCHEMA`, `TokenSettings__Secret`, `PersonalData__EncryptionKey`, `PersonalData__HashKey`, `Cors__AllowedOrigins__0`) se cargan desde el archivo de entorno `/etc/trazza/api.env` de la instancia, fuera del repositorio.
5. Configurar una distribución de **Amazon CloudFront** (`https://d3mwl1okiudzcg.cloudfront.net`) frente a la instancia EC2 para proveer HTTPS y exponer los endpoints REST (`/api/v1/*`), la especificación OpenAPI (`/openapi/v1.json`) y la documentación interactiva en Scalar (`/scalar/v1`) y Swagger UI (`/swagger`).

El repositorio `trazza-platform` también incluye un `Dockerfile` multi-stage para ejecutar la API en un contenedor de forma local, pero el despliegue en producción usa el servicio systemd descrito.
