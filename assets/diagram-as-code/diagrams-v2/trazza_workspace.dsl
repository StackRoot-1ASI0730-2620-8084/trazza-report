workspace "Trazza" "C4 model of the Trazza logistics platform (StackRoot): connects carriers with empty return trips and small/medium entrepreneurs who need to ship goods in Lima." {

    model {

        # ---------------------------------------------------------------
        # People
        # ---------------------------------------------------------------
        carrier = person "Ground Freight Carrier" "Independent driver or owner of a small fleet. Publishes return routes, receives compatible loads, negotiates the rate, shares the vehicle location and confirms the freight payment." "Person"
        entrepreneur = person "Small / Medium Entrepreneur" "Owner of an MSME who posts shipment requests, reviews compatible carriers, tracks the goods, registers the freight payment and rates the service." "Person"

        # ---------------------------------------------------------------
        # External systems (all called from the user's browser)
        # ---------------------------------------------------------------
        osmTiles = softwareSystem "OpenStreetMap Tile Service" "Provides the map tiles rendered by Leaflet." "External"
        nominatim = softwareSystem "Nominatim (OpenStreetMap)" "Geocodes addresses and reverse-geocodes points in Lima." "External"
        osrm = softwareSystem "OSRM" "Calculates the street route drawn between two points." "External"

        # ---------------------------------------------------------------
        # Software system: Trazza Platform
        # ---------------------------------------------------------------
        trazza = softwareSystem "Trazza Platform" "Matches carriers' return trips with entrepreneurs' shipments by corridor and distance, tracks trips in real time with deviation alerts, and records freight settlements, subscriptions and ratings. It does not process the freight payment." {

            landing = container "Landing Page" "Static website with the value proposition for each segment, plans, testimonials, legal pages and links to sign up and sign in. English (en-US) by default, Spanish (es-419) optional." "HTML5, CSS3, JavaScript (AWS Amplify Hosting)" "Static Site"

            webapp = container "Web Application" "Single-Page Application with all of Trazza's functionality for carriers and merchants. English (en-US) by default, Spanish (es-419) optional." "Vue 3, JavaScript, Vite, PrimeVue (Material), Leaflet (AWS Amplify Hosting)" "Web Browser" {

                webIam = component "IAM & Profiles (Frontend)" "Sign up, sign in with JWT and refresh token, profile, identity verification, vehicles, drivers and saved addresses." "Vue Bounded Context Module"
                webMatch = component "Matchmaking & Routing (Frontend)" "Return routes, shipment requests, compatible loads and routes, offers and chat." "Vue Bounded Context Module"
                webMonitor = component "Service Execution & Monitoring (Frontend)" "Trips, live map, GPS simulator (phone or IoT), deviation alerts, incidents and IoT devices." "Vue Bounded Context Module"
                webBilling = component "Payment & Billing (Frontend)" "Plans and subscriptions, freight settlements and cancellation compensations." "Vue Bounded Context Module"
                webReputation = component "Loyalty & Reputation (Frontend)" "Ratings after each trip and loyalty points." "Vue Bounded Context Module"
                webShared = component "Shared Kernel (Frontend)" "Layout, i18n, HTTP client (BaseApi with JWT and Accept-Language), map components, Nominatim geocoding and OSRM routing adapters." "Vue Shared Module"
            }

            api = container "API Application" "RESTful Web Services organized by DDD bounded contexts with CQRS. Secured with JWT, localized in en-US and es-419, documented with OpenAPI (Swagger UI and Scalar)." "C# 14, ASP.NET Core (.NET 10), Entity Framework Core (AWS EC2 behind Amazon CloudFront)" "API" {

                apiIam = component "IAM & Profiles" "Registration, JWT and refresh tokens, BCrypt password hashing, encrypted personal data, simulated RENIEC identity verification, carrier and merchant profiles, vehicles, drivers and saved addresses." "ASP.NET Core Bounded Context"
                apiMatch = component "Matchmaking & Routing" "Core domain: return routes, shipment requests, compatibility by pickup window and distance (25 km by default), match proposals and chat messages." "ASP.NET Core Bounded Context"
                apiMonitor = component "Service Execution & Monitoring" "Trip lifecycle, GPS tracking points from the phone or a simulated IoT device, deviation alerts beyond 2 km from the corridor, incidents and the IoT device stock." "ASP.NET Core Bounded Context"
                apiBilling = component "Payment & Billing" "Plans, subscriptions with simulated payment, freight settlements registered by the merchant and confirmed by the carrier, and cancellation compensations." "ASP.NET Core Bounded Context"
                apiReputation = component "Loyalty & Reputation" "Mutual ratings after a completed trip, reputation summary and loyalty points ledger." "ASP.NET Core Bounded Context"
                apiShared = component "Shared Kernel" "Value objects, unit of work, mediator pipeline (Cortex.Mediator), RFC 9457 ProblemDetails, localization and OpenAPI." "ASP.NET Core Shared Kernel"
            }

            db = container "Database" "Stores users, profiles, fleet, routes, shipment requests, proposals, messages, trips, tracking points, alerts, incidents, plans, subscriptions, settlements, compensations, ratings and loyalty points." "MySQL 8 (Amazon RDS)" "Database"
        }

        # ---------------------------------------------------------------
        # Relationships: Context
        # ---------------------------------------------------------------
        carrier -> trazza "Publishes return routes, negotiates loads, shares location and confirms payments"
        entrepreneur -> trazza "Publishes shipment requests, negotiates, tracks goods, registers payments and rates the service"
        trazza -> osmTiles "Loads map tiles" "HTTPS"
        trazza -> nominatim "Geocodes addresses" "HTTPS/JSON"
        trazza -> osrm "Requests street routes" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: Containers
        # ---------------------------------------------------------------
        carrier -> landing "Learns about the benefits and plans" "HTTPS"
        entrepreneur -> landing "Learns about the benefits" "HTTPS"
        carrier -> webapp "Manages routes, offers, trips and plans" "HTTPS"
        entrepreneur -> webapp "Manages shipments, offers, trips and settlements" "HTTPS"
        landing -> webapp "Redirects to sign up and sign in" "HTTPS"
        webapp -> landing "Links to the Terms & Conditions and Privacy Policy" "HTTPS"
        webapp -> api "Consumes the RESTful Web Services" "JSON/HTTPS (REST + JWT)"
        api -> db "Reads and writes data" "MySQL protocol (EF Core)"
        webapp -> osmTiles "Loads map tiles with Leaflet" "HTTPS"
        webapp -> nominatim "Geocodes addresses" "HTTPS/JSON"
        webapp -> osrm "Requests street routes" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: Web Application components
        # ---------------------------------------------------------------
        webIam -> api "Authentication, users and fleet" "JSON/HTTPS (REST + JWT)"
        webMatch -> api "Routes, requests, proposals and messages" "JSON/HTTPS (REST + JWT)"
        webMonitor -> api "Trips, tracking points, alerts, incidents and IoT devices" "JSON/HTTPS (REST + JWT)"
        webBilling -> api "Plans, subscriptions, settlements and compensations" "JSON/HTTPS (REST + JWT)"
        webReputation -> api "Ratings and loyalty points" "JSON/HTTPS (REST + JWT)"
        webMatch -> webShared "Uses map components and geocoding"
        webMonitor -> webShared "Uses the live map and street routes"
        webMatch -> webIam "Reads the session and the active role"
        webMonitor -> webIam "Reads the session and the active role"
        webBilling -> webIam "Reads the session and the fleet"
        webReputation -> webIam "Reads the session"
        webShared -> osmTiles "Loads map tiles" "HTTPS"
        webShared -> nominatim "Geocodes addresses" "HTTPS/JSON"
        webShared -> osrm "Requests street routes" "HTTPS/JSON"

        # ---------------------------------------------------------------
        # Relationships: API Application components
        # ---------------------------------------------------------------
        webapp -> apiIam "Authentication, users and fleet" "JSON/HTTPS (REST + JWT)"
        webapp -> apiMatch "Routes, requests, proposals and messages" "JSON/HTTPS (REST + JWT)"
        webapp -> apiMonitor "Trips, tracking points, alerts and incidents" "JSON/HTTPS (REST + JWT)"
        webapp -> apiBilling "Plans, subscriptions, settlements and compensations" "JSON/HTTPS (REST + JWT)"
        webapp -> apiReputation "Ratings and loyalty points" "JSON/HTTPS (REST + JWT)"

        apiIam -> db "Users, identities, profiles, fleet and addresses" "EF Core"
        apiMatch -> db "Routes, requests, proposals and messages" "EF Core"
        apiMonitor -> db "Trips, tracking points, alerts, incidents and IoT devices" "EF Core"
        apiBilling -> db "Plans, subscriptions, payments, settlements and compensations" "EF Core"
        apiReputation -> db "Ratings and loyalty point entries" "EF Core"

        apiMatch -> apiIam "Queries profiles and vehicles (ACL facade)"
        apiMatch -> apiMonitor "Starts the trip when a proposal is accepted (ACL facade)"
        apiMonitor -> apiMatch "Queries the agreed route and shipment (ACL facade)"
        apiMonitor -> apiBilling "Checks the plan and IoT monitoring (ACL facade)"
        apiMonitor -> apiReputation "Grants loyalty points for completed trips (ACL facade)"
        apiBilling -> apiMonitor "Queries trips for settlements and compensations (ACL facade)"
        apiReputation -> apiMonitor "Verifies the trip is completed (ACL facade)"
        apiIam -> apiShared "Uses"
        apiMatch -> apiShared "Uses"
        apiMonitor -> apiShared "Uses"
        apiBilling -> apiShared "Uses"
        apiReputation -> apiShared "Uses"

        # ---------------------------------------------------------------
        # Deployment
        # ---------------------------------------------------------------
        production = deploymentEnvironment "Production" {

            deploymentNode "AWS Amplify Hosting" "Static hosting, deployed manually from a build archive" "AWS Amplify" {
                containerInstance landing
                containerInstance webapp
            }

            deploymentNode "Amazon CloudFront" "HTTPS distribution in front of the API" "Amazon CloudFront" {
                deploymentNode "Amazon EC2" "Application server" "Amazon Linux 2023" {
                    deploymentNode "systemd service" "Self-contained .NET 10 build running on Kestrel" "systemd" {
                        containerInstance api
                    }
                }
            }

            deploymentNode "Amazon RDS" "Managed relational database" "Amazon RDS for MySQL 8" {
                containerInstance db
            }
        }
    }

    views {

        systemContext trazza "SystemContext" "System Context diagram (Level 1) of the Trazza Platform." {
            include *
            autoLayout lr
        }

        container trazza "Containers" "Container diagram (Level 2) of the Trazza Platform." {
            include *
            autoLayout lr
        }

        component webapp "Components-WebApp" "Component diagram (Level 3): Web Application, divided by Bounded Contexts." {
            include *
            autoLayout lr
        }

        component api "Components-API" "Component diagram (Level 3): API Application, divided by Bounded Contexts." {
            include *
            autoLayout lr
        }

        deployment trazza "Production" "Deployment" "Deployment diagram of the Trazza Platform on AWS." {
            include *
            autoLayout lr
        }

        styles {
            element "Element" {
                color #1168bd
                stroke #1168bd
                strokeWidth 5
                shape roundedbox
            }
            element "Person" {
                color #2d8000
                stroke #2d8000
                shape person
            }
            element "External" {
                color #c0111f
                stroke #c0111f
            }
            element "Static Site" {
                shape folder
            }
            element "Web Browser" {
                shape webbrowser
            }
            element "API" {
                shape hexagon
            }
            element "Database" {
                shape cylinder
            }
            element "Boundary" {
                strokeWidth 5
            }
            relationship "Relationship" {
                thickness 4
                color #444444
            }
        }
    }
}
