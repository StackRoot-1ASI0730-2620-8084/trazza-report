## 2.4. Big Picture Event Storming

El Big Picture Event Storming es un taller de diseño colaborativo orientado a explorar y comprender el dominio del negocio en su estado actual (As-Is). En esta sesión, el equipo exploró el landscape general del transporte de carga terrestre y la logística para pymes en Lima, identificando los eventos de negocio más representativos, los actores participantes, las herramientas y canales que se utilizan actualmente y, fundamentalmente, los puntos de dolor (pain points) y cuellos de botella operativos que existen antes de la intervención de una plataforma digital.

L El equipo siguió el procedimiento del Big Picture Event Storming: exploración de eventos de dominio en pasado, ordenamiento en una línea de tiempo, identificación de los actores y de las acciones manuales que los desencadenan, registro de las herramientas y reglas informales que se usan hoy, y marcación de los puntos de dolor. El resultado se organizó en cuatro fases: Onboarding, Emparejamiento, Ejecución y monitoreo, y Cierre. Al tratarse de un modelado As-Is, el tablero no incluye ningún sistema de Trazza; los eventos, herramientas y puntos de dolor se sustentan en las entrevistas (2.2.2) y su análisis (2.2.3).
El equipo siguió el procedimiento del Big Picture Event Storming: exploración de eventos de dominio en pasado, ordenamiento en una línea de tiempo, identificación de los actores y de las acciones manuales que los desencadenan, registro de las herramientas y reglas informales que se usan hoy, y marcación de los puntos de dolor. El resultado se organizó en cuatro fases: Onboarding, Emparejamiento, Ejecución y monitoreo, y Cierre. Al tratarse de un modelado As-Is, el tablero no incluye ningún sistema de Trazza; los eventos, herramientas y puntos de dolor se sustentan en las entrevistas (2.2.2) y su análisis (2.2.3).

A continuación, se presenta el esquema visual del Big Picture Event Storming. En el tablero, los post-its amarillos representan actores; los azules, comandos; los naranjas, eventos de dominio; los verdes, herramientas o canales actuales; los morados, reglas informales; y los rojos, puntos de dolor.

![Big Picture Event Storming As-Is - Fase de Onboarding](../assets/images/chapter2/big-picture-event-storming/as-is-onboarding.png)
<p align="center"><em>Figura 2.4.1. Fase de Onboarding. Fuente: elaboración propia en FigJam.</em></p>
<br>

![Big Picture Event Storming As-Is - Fase de Emparejamiento](../assets/images/chapter2/big-picture-event-storming/as-is-emparejamiento.png)
<p align="center"><em>Figura 2.4.2. Fase de Emparejamiento. Fuente: elaboración propia en FigJam.</em></p>
<br>

![Big Picture Event Storming As-Is - Fase de Ejecución y monitoreo](../assets/images/chapter2/big-picture-event-storming/as-is-ejecucion-monitoreo.png)
<p align="center"><em>Figura 2.4.3. Fase de Ejecución y monitoreo. Fuente: elaboración propia en FigJam.</em></p>
<br>

![Big Picture Event Storming As-Is - Fase de Cierre](../assets/images/chapter2/big-picture-event-storming/as-is-cierre.png)
<p align="center"><em>Figura 2.4.4. Fase de Cierre. Fuente: elaboración propia en FigJam.</em></p>

> Big Picture Event Storming (As-Is): https://www.figma.com/board/BvAITEgpN7W3CHoXmjdnHA/AS-IS?node-id=0-1&p=f&t=z44Swmzm1nfj6CPB-0
> Big Picture Event Storming (As-Is): https://www.figma.com/board/BvAITEgpN7W3CHoXmjdnHA/Untitled?node-id=0-1&p=f&t=MVElIq2OVrxnrD82-0

### Narrativas de Negocio (As-Is)

A partir de la exploración del dominio actual, se han derivado las siguientes narrativas principales que reflejan el funcionamiento operativo cotidiano y los problemas reales que enfrentan los actores involucrados. Cada una se sustenta en los hallazgos del análisis de entrevistas (2.2.3) y alimenta el Design-Level EventStorming (4.6.1).

**Narrativa 1: La Búsqueda Informal y el Retorno Vacío (Perspectiva del Transportista)**
Joaquín culmina la descarga de un flete de abarrotes en el Centro de Lima y se estaciona en la vía pública para evaluar su viaje de regreso hacia su base en La Molina. Con el objetivo de no regresar con la tolva vacía y perder dinero en combustible y peajes, abre su teléfono móvil y revisa manualmente múltiples grupos de WhatsApp de transportistas, además de realizar llamadas directas a conocidos y comerciantes habituales. Tras esperar cerca de una hora entre mensajes dispersos, tarifas no estandarizadas y solicitudes incompatibles con la capacidad de su vehículo, Joaquín no logra concretar ningún flete. Frustrado por el tiempo perdido y el tráfico acumulado en la Vía de Evitamiento, enciende el camión y retorna con la unidad vacía, asumiendo el gasto operativo con los ingresos obtenidos únicamente en el viaje de ida.

**Narrativa 2: Coordinación Fragmentada e Incertidumbre en el Despacho (Perspectiva de la MYPE)**
Jannet administra su emprendimiento de cosméticos en Ate y necesita trasladar urgentemente veinte paquetes de mercadería hacia diversos clientes en distritos vecinos. Al no contar con una flota de reparto propia, recurre a su proveedor de transporte habitual mediante llamadas y mensajes de WhatsApp. Sin embargo, el transportista le indica que sus unidades están ocupadas en otra ruta y no puede atenderla ese día. Ante la premura, Jannet solicita recomendaciones en grupos de comerciantes y contacta a un conductor desconocido. Tras negociar una tarifa de flete de manera informal y sin garantías claras, entrega los paquetes con alta preocupación, debiendo llamar repetidamente al conductor durante la tarde para saber si su mercadería sigue en camino o si ya fue entregada, careciendo de cualquier mecanismo de seguimiento en vivo.

**Narrativa 3: Intermediación Abusiva y Riesgos en el Cobro (Fricción en Ruta)**
Ariana, transportista independiente en San Juan de Lurigancho, termina un viaje de reparto interurbano y se acerca a una zona de descarga buscando conseguir carga hacia el norte de la ciudad. Un intermediario informal le ofrece conectarla con un comerciante que busca flete inmediato, pero le exige el pago de una comisión injusta solo por compartirle el número telefónico de contacto. Ariana acepta por necesidad de rentabilizar su retorno y se comunica con el cliente, acordando de palabra las condiciones del traslado y el pago. Durante todo el trayecto hacia el punto de destino, Ariana experimenta la incertidumbre de no saber si el cliente cumplirá con cancelar el dinero al descargar, arriesgando su tiempo y el desgaste de su furgón en un entorno de alta desconfianza.

**Narrativa 4: Retrasos y Falta de Visibilidad en Entregas Críticas (Punto de Dolor de la Distribución)**
Almendra, encargada de operaciones en una pyme tecnológica en La Victoria, acumula pedidos de computadoras y repuestos para ser recogidos al finalizar la tarde por una empresa de carga tercerizada, con la promesa comercial de entregarlos a sus clientes finales en menos de 24 horas. Ante una congestión vehicular severa en las avenidas principales de Lima, el transportista toma desvíos imprevistos y se demora más de lo acordado, sin poder comunicarse oportunamente con Almendra por estar al volante. Almendra empieza a recibir llamadas y reclamos de clientes insatisfechos y se ve imposibilitada de darles una respuesta precisa sobre la hora de llegada o la ubicación exacta de los equipos de alto valor, evidenciando una grave falta de trazabilidad y comunicación estructurada en el servicio tradicional.
