# Parcial 2024 - 2do Cuatrimestre

**Materia:** Arquitectura de Soluciones Digitales (81.57)
**Modalidad:** Con libro abierto o chatGPT

---

## Escenario: MoviFlex

MoviFlex, una innovadora empresa de transporte y movilidad urbana, ha revolucionado la forma en que los ciudadanos se desplazan en las ciudades. Con un crecimiento sostenido en su base de usuarios, se ha establecido como una plataforma integral que ofrece no solo servicios de movilidad bajo demanda (como autos, bicicletas y scooters eléctricos), sino también soluciones de logística de "última milla" para comercios locales, incluyendo entrega a domicilio.

Recientemente, MoviFlex ha lanzado una nueva funcionalidad: una app que permite a los usuarios reservar vehículos con la opción de compartir el viaje (carpooling) y reducir costos, al mismo tiempo que se promueve la sostenibilidad urbana. Esta opción ha sido bien recibida, lo que ha generado un aumento significativo en el tráfico de la aplicación y, en consecuencia, una mayor demanda de servicios.

Sin embargo, la rápida adopción ha expuesto las limitaciones de su arquitectura monolítica actual, desarrollada como un prototipo que se fue evolucionando. Durante picos de uso, especialmente en horas pico como la ida al trabajo y durante eventos especiales en la ciudad, el sistema ha experimentado lentitudes y hasta caídas frecuentes. Esto ha resultado en una insatisfacción creciente entre los usuarios y ha generado preocupación sobre la capacidad de la plataforma para responder eficientemente a la demanda.

Además, la empresa enfrenta el desafío de integrar un sistema de pago avanzado que permita transacciones seguras y rápidas, así como la gestión de datos en tiempo real de la disponibilidad de vehículos, la ubicación de los usuarios, y el estado de los viajes en curso. Debe garantizar que estos datos sean protegidos contra accesos no autorizados y ataques cibernéticos, dada la sensibilidad de la información personal y financiera de sus clientes.

En este contexto, MoviFlex busca propuestas para tomar una decisión:

1. Crecer la infraestructura actual para soportar mayor carga y aprovechar lo que ya está funcionando, o migrar a una arquitectura más flexible y escalable que pueda adaptarse a la creciente demanda.
2. Implementar servicios adicionales, como la integración de APIs para colaborar con otros proveedores de movilidad y servicios urbanos, maximizando así la oferta de su plataforma.
3. Mejorar la experiencia del usuario, garantizando que la disponibilidad del servicio sea alta, minimizando el tiempo de inactividad y optimizando el rendimiento de la aplicación.

**Tu misión como asesor del proyecto:** Visualiza una plataforma que evoluciona y se adapta, incorporando nuevas características y tecnologías emergentes sin comprometer la estabilidad del servicio.

---

## Parte 1 (con libro abierto o chatGPT)

### 1. Diagrama de contexto
- Diseña un diagrama de contexto que represente los diversos actores y sistemas que interactúan con MoviFlex.

### 2. Drivers Fundamentales
- Define dos drivers tecnológicos esenciales para la nueva arquitectura, justificando su importancia en relación con el escenario presentado y cómo impactan la operación de MoviFlex.
- Identifica restricciones potenciales que puedan limitar el desarrollo de la solución propuesta.

### 3. Atributos de calidad
- Especifica tres atributos de calidad vitales para el éxito del nuevo sistema. Ordénalos por prioridad y explica la justificación detrás de cada elección, incluyendo valores o requisitos específicos si es relevante.

### 4. Comparativa de arquitectura
- Dado que competidores están avanzando hacia arquitecturas de microservicios, evalúa si MoviFlex debería seguir una dirección similar o si sería más efectivo escalar su arquitectura actual. Proporciona al menos dos ventajas y dos desventajas de la estrategia que proponés, incluyendo estrategias de mitigación para las desventajas identificadas.

### 5. CI/CD
- ¿Recomendarías la utilización de métodos de CI/CD en el desarrollo y operación de la plataforma? Justifica tu respuesta en menos de 10 renglones, enfocándose en sus beneficios respecto a la agilidad y la calidad del software.

---

## Parte 2

Parte sin Chat en mi Parcial (solo 3 preguntas):
Cambiar la arquitectura para el contexto que se mencionaba en el texto que era sobre un equipo de radio con ia o algo asi pero era chamuyo + diagrama de contexto cambiarlo y agregarle esta nueva entidad + diagrama de las 4 capas que se ve en la materia aplicadas en cada una según la nueva arquitectura
2 debilidades/problemas del modelo o algo así y como las mitigarias
Cómo aplicarías o si aplicarias SRE en la arquitectura y mencionar cuales son sus funciones o utilidades algo así

