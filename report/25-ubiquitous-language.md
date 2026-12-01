## 2.5. Ubiquitous Language
| Term (EN) | Definición (ES) |
|---|---|
| **Carrier** (Transportista) | Conductor independiente o dueño de una flota pequeña/mediana que ofrece espacio de carga disponible, especialmente en su viaje de retorno. Es el usuario del lado de la **oferta**. |
| **Fleet** (Flota) | Conjunto de vehículos (de 1 a 5 unidades, según el perfil predominante) administrados por un mismo transportista. |
| **Merchant** (Emprendedor/Pyme) | Dueño o gestor de una micro, pequeña o mediana empresa (comercial, manufacturera o agrícola) que necesita enviar mercadería sin contar con contratos fijos con grandes operadores logísticos. Es el usuario del lado de la **demanda**. |
| **Shipment** (Envío/Carga) | Mercadería publicada por un Merchant que requiere ser trasladada de un punto de origen a un punto de destino dentro de Lima. |
| **Empty Backhaul** (Flete Vacío) | Trayecto de retorno que realiza un Carrier sin mercadería a bordo, generando pérdida de rentabilidad (hasta 30%) y mayor huella de carbono. Es el problema central que resuelve Trazza. |
| **Available Capacity** (Espacio Disponible) | Capacidad de carga ociosa que un Carrier publica en la plataforma, normalmente correspondiente a un viaje de retorno. |
| **Match** (Emparejamiento) | Vinculación automática entre un Shipment publicado por un Merchant y la Available Capacity de un Carrier, sugerida por la plataforma cuando la hora de salida de la ruta cae en la ventana de recojo y el origen y destino de la ruta están cerca del recojo y la entrega (25 km o menos por defecto). |
| **Route Optimization** (Optimización de Ruteo) | Cálculo del trayecto más eficiente entre el punto de recojo y el de entrega. En la versión actual el trazado por calles se obtiene de OSRM; la optimización con algoritmos propios (Dijkstra, TSP) es una evolución futura. |
| **Cost Matrix** (Matriz de Costos) | Estructura de datos que compara distancias, tiempos y costos entre distintas combinaciones de rutas posibles. Forma parte de la optimización de ruteo prevista a futuro. |
| **Tracking** (Monitoreo/Trazabilidad) | Seguimiento en tiempo real de la ubicación y estado de la mercancía durante el trayecto, mediante el GPS del teléfono del conductor o un dispositivo IoT (simulado en la versión actual), con alertas cuando el vehículo se aleja más de 2 km del corredor. |
| **External Settlement** (Liquidación Externa) | Principio de diseño por el cual Trazza no procesa el pago del flete: el Merchant paga al Carrier por canales externos, registra el pago en la app (Freight Settlement) y el Carrier lo confirma. Trazza solo cobra sus planes de suscripción. |
