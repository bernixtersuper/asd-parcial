Arquitectura de la
Tecnología Informática
Gustavo Brey
Gaston Escobar
Federico Catinello

AGENDA
● Evolución a Microservicios
● Estilo de Arquitectura de Microservicios
● APIs, Gateway y Seguridad
● Persistencia e Integración

AGENDA
● Evolución a Microservicios
● Estilo de Arquitectura de Microservicios
● APIs, Gateway y Seguridad
● Persistencia e Integración

LA PREHISTORIA
Gerencia de Sucursales Gerencia de Finanzas
CRM ERP
PARADIGMA
Core Portales
Un grupo de funciones de negocio, una
solución
CARACTERÍSTICAS
Para el ecosistema, cada solución es una
caja negra.
Gerencia de Operaciones Gerencia de Marketing
[record | mainframe | batch ]

ALBORES DE LA INTEGRACIÓN
| Gerencia de Sucursales Gerencia de Finanzas |     |     |     |     |
| ------------------------------------------- | --- | --- | --- | --- |
| CRM                                         | ERP |     |     |     |
PARADIGMA
Muchas funciones de negocio relacionadas,
muchas soluciones interconectadas
| Core | Portales |     |     |     |
| ---- | -------- | --- | --- | --- |
CARACTERÍSTICAS
Se exponen funciones al ecosistema.
Muchas formas correctas de conectarse
| Gerencia de Operaciones Gerencia de Marketing |       |      |       |          |
| --------------------------------------------- | ----- | ---- | ----- | -------- |
| [rpc|corba|rmi|com]                           | [ftp] | [mq] | [etl] | [socket] |

BUS DE SERVICIOS
CRM ERP
PARADIGMA
Interconectamos acciones para dar distintas
soluciones entre funciones de negocio
concentrando el canal. El paradigma SOA
(Arquitectura Orientada a Servicios) se pone de
moda.
CARACTERÍSTICAS
Una forma correcta de conectarse.
Cada integración es una acción.
Creamos un idioma universal. Pero el canal tiene
Core Portales vida propia, es independiente. Aunque tiene una
noción de lo que se está hablando, no comprende
necesariamente el contenido ni el motivo de la
conversación.
[middleware] [soap|xml] [soa|esb|bpm|jee] [jboss|websphere|weblogic]

EN BUSQUEDA DE LO SIMPLE
PARADIGMA
Todos solucionan todo?!
Quien soluciona qué?
Y los fallos?
Y los problemas de negocio comunes?
Cómo cambio más rápido?
Todas las funciones priorizan los mismos
atributos de calidad?
CARACTERÍSTICAS
Aumenta el acoplamiento
Hacemos donde se puede hacer más rápido
Escalabilidad manual
Tunning
Troubleshooting
Velocidades de cambio distintas!!
[miniservices] [sdks] [json] [REST] [webapis]

LA EDAD REACTIVA
PARADIGMA
Una pequeña solución independiente para cada
necesidad de negocio, disponible para todo el
ecosistema
CARACTERÍSTICAS
Se integran recursos, no acciones.
Cada equipo es responsable de su dominio.
Independencia de despliegue
Cada pieza es dueña de sus Persistencia
Consistencia eventual
Resiliencia y Elasticidad (autoscaling)
Los sistemas van a fallar. La energía no se pone en
prevenir fallos, sino en compensarlos.
[microservices] [APIs] [CQRS] [event sourcing] [data pump] [circuit breakers]

CLOUD NATIVE EVOLUTION

AGENDA
● Evolución a Microservicios
● Estilo de Arquitectura de Microservicios
● APIs, Gateway y Seguridad
● Persistencia e Integración

INTRO A MICROSERVICIOS

DEFINICIÓN CONCEPTUAL
InfoQ.com
Microservices.io

CONCEPTOS RELACIONADOS
● Single Responsibility Principle
● Circuit Breaker
● Separación entre componentes
● Manejo de Transacciones
Distribuidas
● Design for failure

TWELVE FACTOR
Es una metodología para construir aplicaciones en entornos
cloud que:
● Usan formatos declarativos para la automatización
de la configuración, para minimizar el tiempo y el
| coste  | que  | supone  | que  | nuevos  | desarrolladores  |     | se  |
| ------ | ---- | ------- | ---- | ------- | ---------------- | --- | --- |
unan al proyecto;
● Tienen un contrato claro con el sistema operativo
| sobre         |     | el  que  | trabajan,  | ofreciendo       |     | la  máxima  |     |
| ------------- | --- | -------- | ---------- | ---------------- | --- | ----------- | --- |
| portabilidad  |     |          | entre      | los  diferentes  |     | entornos    | de  |
ejecución;
| ● Son  | apropiadas  |     | para  | desplegarse  |     | en  modernas  |     |
| ------ | ----------- | --- | ----- | ------------ | --- | ------------- | --- |
plataformas en la nube, obviando la necesidad de
servidores y administración de sistemas;
| ● Minimizan  |     | las  | diferencias  |     | entre  | los  entornos  | de  |
| ------------ | --- | ---- | ------------ | --- | ------ | -------------- | --- |
desarrollo y producción, posibilitando un despliegue
continuo para conseguir la máxima agilidad;
● Y pueden escalar sin cambios significativos para las
| herramientas,  |     |     | la  arquitectura  |     | o   | las  prácticas  | de  |
| -------------- | --- | --- | ----------------- | --- | --- | --------------- | --- |
desarrollo.

ARCHITECTURE AT GLANCE

AGENDA
● Evolución a Microservicios
● Estilo de Arquitectura de Microservicios
● APIs, Gateway y Seguridad
● Persistencia e Integración

APIs

GATEWAY

SEGURIDAD

AGENDA
● Evolución a Microservicios
● Estilo de Arquitectura de Microservicios
● APIs, Gateway y Seguridad
● Persistencia e Integración

PERSISTENCIA

INTEGRACIÓN

CONCLUSIONES
Ventajas Desventajas
● CI/CD para TTM ● Descomposición.
● Facilidad en la Mantenibilidad ● Complejidad creciente en la
● Despliegue independiente. distribución de sistemas.
● Escalabilidad independiente. ● Coordinación para la entrega de
● Permite a equipos trabajar de funcionalidades que incorporan
manera autónoma. muchos cambios.
● Facilidad para mejorar las ● Requiere madurez de las áreas de IT
tecnologías y experimentar. Infra. Devops.
● Fault isolation.

Preguntas

Preguntas

Preguntas

Muchas gracias
