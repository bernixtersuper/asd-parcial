AIIAI Y IA
AIA  A
ÍA IÁIA
i Iegai,
i eliey,
i eig
1

Agenda
| • Application | Lifecycle | Management |
| ------------- | --------- | ---------- |
•
| Continuous | Integration |     |
| ---------- | ----------- | --- |
| Continuous | Delivery    |     |
•
| Continuous | Deployment |     |
| ---------- | ---------- | --- |
•

| Application |             |                |               | Lifecycle |     |        | Management     |      |          |     |               |          |     |
| ----------- | ----------- | -------------- | ------------- | --------- | --- | ------ | -------------- | ---- | -------- | --- | ------------- | -------- | --- |
|             | La          | administración |               |           |     | del    | ciclo          | de   | vida     | de  | la aplicación |          |     |
|             | define      |                | las           | reglas    | del | camino |                | para | todo     | el  | ciclo         | de vida  |     |
|             |             | del            | software      |           | y   | los    | sistemas.      |      | El       | ALM | exitoso       |          |     |
|             | proporciona |                |               | claridad  |     |        | en todo        | el   | esfuerzo |     | de            | entrega, |     |
|             | desde       |                | la definición |           |     | de     | requisitos     |      | hasta    | la  | creación,     |          | el  |
|             |             | empaquetado    |               |           |     | y la   | implementación |      |          | del | código        |          |     |

| Application | Lifecycle | Management |
| ----------- | --------- | ---------- |

| Desafíos | de la | Construcción | de Software |
| -------- | ----- | ------------ | ----------- |

|     | Desafíos | de la | Construcción | de Software |
| --- | -------- | ----- | ------------ | ----------- |
IT
n tes
m b ie
|     | de A |     |     |     |
| --- | ---- | --- | --- | --- |
Recreación
le s
nu a
M a
s
g u e
Desplie
|     | Manuales |     | o   |     |
| --- | -------- | --- | --- | --- |
d
a
n
|     | ing | o   |     |     |
| --- | --- | --- | --- | --- |
si o
| e s t |     | er  | nt  |     |
| ----- | --- | --- | --- | --- |
| T     |     | V   | e   |     |
|       |     | s   | mi  |     |
e
nt ri
e
|     | F u | u   | e   |     |
| --- | --- | --- | --- | --- |
q
g o
|     | di  | R e |     |     |
| --- | --- | --- | --- | --- |
ó
| C   |     | d   |     |     |
| --- | --- | --- | --- | --- |
a
d
bili
a
a z
Tr

| Deployment      |                | Pipelines |             |               |     |                   |                |     |           |
| --------------- | -------------- | --------- | ----------- | ------------- | --- | ----------------- | -------------- | --- | --------- |
| Es una          | implementación |           |             | automatizada  |     | del               | proceso        | de  | creación, |
| implementación, |                | prueba    |             | y lanzamiento |     | de                | su aplicación. |     | Cada      |
| organización    |                | tendrá    | diferencias |               | en  | la implementación |                |     | de sus    |
pipelines de implementación, dependiendo de su flujo de valor
| para | la liberación |     | de        | software, | pero       | los | principios | que | las |
| ---- | ------------- | --- | --------- | --------- | ---------- | --- | ---------- | --- | --- |
|      |               |     | gobiernan |           | no varían. |     |            |     |     |

Configuration Management
La gestión de la configuración se refiere al proceso mediante
el cual todos los artefactos relevantes para su proyecto, y las
relaciones entre ellos, se almacenan, recuperan, identifican y
modifican de forma única, segura y que permite entregar valor
a través del Deployment Pipeline.
Environment
Source Dependency
Configuration
Control Management

| Intro | a Continuous | Integration |
| ----- | ------------ | ----------- |

| Intro         | a Continuous |             | Integration |        |         | - Auto |
| ------------- | ------------ | ----------- | ----------- | ------ | ------- | ------ |
| 1. Pre-checks |              |             |             |        |         |        |
| 2. Commit     |              | Messages    | - Semantic  |        | Commits |        |
| 3. Test       | Driven       | Development |             | / Unit | Test    |        |
| 4. Build      | Automation   |             |             |        |         |        |

| Intro |                  | a      | Continuous |              |               |             |            | Integration |     | - Git |
| ----- | ---------------- | ------ | ---------- | ------------ | ------------- | ----------- | ---------- | ----------- | --- | ----- |
|       | Git              | es un  | software   |              |               | de control  |            | de          |     |       |
|       | versiones        |        |            | diseñado     |               | por         | Linus      |             |     |       |
|       | Torvalds,        |        | pensando   |              | en            | la          | eficiencia |             | y   |       |
|       | la confiabilidad |        |            | del          | mantenimiento |             |            |             | de  |       |
|       | versiones        |        | de         | aplicaciones |               |             | cuando     |             |     |       |
|       | éstas            | tienen |            | un           | gran          | número      |            | de          |     |       |
|       | archivos         |        | de         | código       |               | fuente.     |            | Su          |     |       |
|       | propósito        |        | es         | llevar       | registro      |             | de         | los         |     |       |
|       | cambios          | en     | archivos   |              | de            | computadora |            |             |     |       |
|       | y coordinar      |        |            | el trabajo   |               | que         | varias     |             |     |       |
|       | personas         |        | realizan   |              | sobre         |             | archivos   |             |     |       |
compartidos.

| Intro | a Continuous | Integration | - Git |
| ----- | ------------ | ----------- | ----- |

| #1  | - Dinámica |     |     | en  | equipo |     |     | - CI/CD |     |     |     |     |
| --- | ---------- | --- | --- | --- | ------ | --- | --- | ------- | --- | --- | --- | --- |
Tienen 10 investigar en grupo para investigar y entender trajo
|     |           |      |           | GIT         | al        | versionado |     | de          | código.      |                |     |     |
| --- | --------- | ---- | --------- | ----------- | --------- | ---------- | --- | ----------- | ------------ | -------------- | --- | --- |
| 1.  | ¿Cuales   |      | fueron    |             | sus       | ventajas?  |     |             |              |                |     |     |
| 2.  | ¿Cuales   |      | son       | sus         | desafíos? |            |     |             |              |                |     |     |
| 3.  | Enumere   |      | las       | Plataformas |           |            | Git | disponibles |              | e identifiquen |     | si  |
|     | son       | o no | Open      |             | Source    | y          | si  | tienen      | la capacidad |                | de  |     |
|     | funcionar |      | OnPremise |             |           | o Cloud.   |     |             |              |                |     |     |

| Continuous |                |          | Integration |     |
| ---------- | -------------- | -------- | ----------- | --- |
|            | La integración |          |             |     |
| continua   |                | requiere |             | que |
| cada       | vez            | que      | alguien     |     |
| realice    |                | algún    | cambio,     |     |
| se         | construya      |          |             | la  |
| aplicación |                | completa |             | y   |
| se ejecute |                | un       | conjunto    |     |
| completo   |                | de       | pruebas     |     |
automatizadas.

| Continuous |              | Integration  | - Beneficios |
| ---------- | ------------ | ------------ | ------------ |
| ● Mitiga   | los riesgos  | técnicos     |              |
| ● Mejora   | la confianza | del equipo   |              |
| ● Mejora   | la calidad   | del software |              |
integrado
| ● Reduce | tiempos         | de entrega |     |
| -------- | --------------- | ---------- | --- |
| ● Mejora | la comunicación |            |     |

Continuous Delivery
En el ciclo de entrega continua, los cambios aislados combinados y
validados durante el CI se pueden combinar con el código de producto
restante. Luego, el conjunto se pasa a través de cada vez más tipos
de pruebas. El objetivo del continuous delivery no es necesariamente
desplegar el resultado final, sino probar que el resultado final es
desplegable.
Coding
Artefactos
Infrastructure
Testing
Metrics and
Agnósticos al
as Code
Strategy
Analysis
Entorno

| Continuous | Delivery | - Testing | Strategy |
| ---------- | -------- | --------- | -------- |
La automatización en el Testing permite reducir los tiempos de entrega
y mejorar la calidad, aunque no siempre genera ahorros. Se debe
contemplar los diferentes niveles de Testing: Unit, Component,
Contract, Integration, Performance, UX/UI, E2E y Regression Testing

| Continuous       |          |         | Delivery        |          | -     | Static    | Code | Analysis |            |
| ---------------- | -------- | ------- | --------------- | -------- | ----- | --------- | ---- | -------- | ---------- |
| Las herramientas |          |         | de análisis     | estático |       | de código |      |          |            |
| permiten         | realizar |         | chequeos        | sobre    | la    | salud     | del  |          |            |
| código           | fuente   | brindar | detalles        |          | de la | calidad   | y    |          |            |
|                  | posibles |         | inconvenientes. |          |       |           |      | CODE     | UNIT TEST  |
|                  |          |         |                 |          |       |           |      | SMELL    | COVERAGE   |
|                  |          |         |                 |          |       |           |      | BUGS     | SECURITY   |
|                  |          |         |                 |          |       |           |      | CODING   | COMPLEXITY |
GUIDELINE
S

| Continuous     |                 |           | Deployment |            |          |          |             |      |           |      |                |     |     |
| -------------- | --------------- | --------- | ---------- | ---------- | -------- | -------- | ----------- | ---- | --------- | ---- | -------------- | --- | --- |
| Es             | un              | proceso   |            | que        | se puede |          | agregar     |      | al final  |      | del proceso    |     | de  |
| entrega        |                 | continua. |            | La         | idea     | es       | que,        | dado | que       | el   | flujo continuo |     |     |
|                | de              | entrega   | ha         | demostrado |          |          | que         | los  | últimos   |      | cambios        | son |     |
|                | implementables, |           |            |            | debemos  |          | automatizar |      |           | el   | proceso        | de  |     |
| implementación |                 |           |            | y          | seguir   | adelante |             | y    | desplegar |      | el resultado.  |     |     |
|                |                 |           |            |            |          |          |             |      |           | Blue | / Green        |     |     |
Staged
|     | Manual | Check |     |     |     |     |     |     |     |     |     |     |     |
| --- | ------ | ----- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
Deployment
Deployments

| Continuous   |                |         |           | Deployment |       | - Blue | Green | Deployment |
| ------------ | -------------- | ------- | --------- | ---------- | ----- | ------ | ----- | ---------- |
| La           | implementación |         |           |            | blue- |        |       |            |
| green        |                | es      | una       | técnica    | que   |        |       |            |
|              | reduce         |         | el tiempo |            | de    |        |       |            |
| inactividad. |                |         | Se        | despliega  |       |        |       |            |
|              | una            | nueva   | instancia |            | del   |        |       |            |
|              | Servicio,      |         | y hasta   | que        | no    |        |       |            |
| esté         |                | probado | el        | Green,     | no    |        |       |            |
|              | se routea      |         | o se      | apaga      | el    |        |       |            |
Blue.

CI/CD/CD

| #2     | - Dinámica |               | en     | equipo     |           | -   | CI/CD          |              |
| ------ | ---------- | ------------- | ------ | ---------- | --------- | --- | -------------- | ------------ |
| Tienen |            | 10’ para      | buscar |            | y definir | la  | plataforma     | de Pipelines |
| CI/CD  |            | más utilizada |        | para       | siguiente |     | los siguientes | lenguajes:   |
| 1.     | Grupo      | 1 = Java      |        |            |           |     |                |              |
| 2.     | Grupo      | 2 = Python    |        |            |           |     |                |              |
| 3.     | Grupo      | 3 = .NET      |        |            |           |     |                |              |
| 4.     | Grupo      | 4 = Node      | /      | JavaScript |           |     |                |              |
| 5.     | Grupo      | 5 = Mobile    |        | Nativo     |           |     |                |              |
| 6.     | Grupo      | 6 = Ruby      |        |            |           |     |                |              |

AIIAI Y IA
A?
23

CI/CD/CD
