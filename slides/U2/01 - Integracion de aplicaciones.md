INTEGRACION DE APLICACIONES

POR QUE INTEGRAR?

FLASHBACK...

Gerencia de Sucursales

Gerencia de Finanzas

CRM

Core

ERP

Portales

Gerencia de Operaciones

Gerencia de Marketing

PARADIGMA

Un grupo de funciones de negocio, una
solución

CARACTERÍSTICAS

Para el ecosistema, cada solución es una
caja negra.

ALBORES DE LA INTEGRACIÓN

Gerencia de Sucursales

Gerencia de Finanzas

CRM

Core

PARADIGMA

ERP

Muchas funciones de negocio relacionadas,
muchas soluciones interconectadas

Portales

CARACTERÍSTICAS

Se exponen funciones al ecosistema.
Muchas formas correctas de conectarse

Gerencia de Operaciones

Gerencia de Marketing

OBJETIVOS

➔ Consumir información de third-party

➔ Distribuir información centralizada

➔ Centralizar información variada y proveniente

de diferentes fuentes

➔ Resolver una problemática de forma integral

ESTRATEGIAS

ESTRATEGIAS

USER INTERFACE

CONCEPTO

La integración por interfaz de usuario busca
emular de manera automatizada las tareas
manuales que implica hacer uso de un sistema.

Este mecanismo es muy utilizado en el caso de
modernización de aplicaciones, o en la
búsqueda de eficiencia operativa sin necesidad
de modificar profundamente los sistemas
existentes.

Caso: RPA

PROS

➔ Rapidez de

implementación

➔ No requiere

modificaciones en
legados

CONS

➔ Complejo de gobernar

o evolucionar

➔ Arrastra problemas

existentes en legados

➔ Alto acoplamiento

CONCEPTO

PROS

ESTRATEGIAS

TRANSFERENCIA DE ARCHIVOS

Dos roles aplicativos, el productor (genera la
información a transmitir) y el consumidor
(obtiene y procesa).

El contrato es el archivo, cuestiones como el
encoding, el formato y cómo lo maneja cada
aplicación puede atentar a la interoperabilidad.

Otros aspectos como frecuencia de creación y
manejo de novedades también son claves.

➔ Oculta detalles internos

de aplicaciones

➔ Desacoplamiento

mediante file server

CONS

➔ Complejo de
implementar

➔ Acuerdo en muchas

cuestiones

ESTRATEGIAS

DB COMPARTIDA

CONCEPTO

Cuando el tiempo en la entrega es un aspecto a
cumplir, elegimos la integración por bases de
datos.

Permite desacoplar de igual manera que
archivos, pero se la recomienda para los casos
donde se requiere una integración online.

Hoy en día se desaconseja en la mayoría de
situaciones debido a su acoplamiento y
dificultad de migración.

PROS

➔ Performance y entrega

inmediata

➔ Robustez al delegar el

servicio a la bd

➔ Simplicidad e

interoperabilidad

CONS

➔ Acoplamiento en
modelo de datos

➔ Despliegues pueden
generar mucho
impacto

➔ Gobierno y evolución

complejos

ESTRATEGIAS

CONCEPTO

Estrategia por lejos más utilizada para
aplicaciones que requieren trabajar en forma
coordinada.

Supone entender a cada aplicación como una
caja negra, ocultando su complejidad de
implementación, pero brindando sus funciones
para que puedan ser aprovechadas por
aplicaciones externas.

LLAMADA REMOTA

Caso: Java RMI, SOAP, REST, GRPC, WebSockets

PROS

➔ Contrato claro y

estándar

➔ Independiente a la

tecnología

CONS

➔ Ambas aplicaciones

deben estar
disponibles

ESTRATEGIAS

ORIENTADO A MENSAJES

CONCEPTO

Se distinguen 3 roles:

●
●
●

app proveedora (genera mensajes)
app consumidora (recibe mensajes)
canal (asegura la transmisión)

El secreto de esta estrategia es que la
comunicación pueda ser asincrónica, osea que
el proveedor de la información no requiera una
respuesta inmediata del consumidor.

El canal entonces será responsable por la
trazabilidad y entrega de los mensajes,
pudiendo tener que reintentar en caso de
errores.

Caso: Active MQ, Kafka, Redis

PROS

➔ Desacoplamiento y

asincronía

➔ No depende de
disponibilidad o
performance de
extremos

➔ Entregar el mensaje a
varias entidades

➔ Actuar en base a

eventos

CONS

➔ Casos donde requiere
respuesta inmediata

➔ Manejo más complejo
por reintentos ante
demoras o errores

CONCLUSION

APLICACIONES POLÍGLOTAS

Hoy en día no existen organizaciones que no
requieran integración entre sus aplicaciones, y
si las hay, son las menos. Los arquitectos no
podemos escapar a analizar estas estrategias
disponibles a la hora de afrontar una
problemática semejante.

Es necesario aclarar que una aplicación no
estará integrada con otras usando una única
estrategia, sino una combinación de las
detalladas, seleccionadas en base a los atributos
de calidad y naturaleza de la problemática a
cubrir.

GRACIAS!


