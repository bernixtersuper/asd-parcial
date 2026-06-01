Arquitectura de la
Tecnología Informática
SRE I - Design
Gustavo Brey
Gaston Escobar
Federico Catinello

AGENDA
Modelos Operativos
Kubernetes
EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
SRE Intro

SPOTIFY
WAY

DESAFÍOS ARQUITECTURALES
#1 PRODUCTO VS PROYECTO
#2 MODELO OPERATIVO / CULTURA
#3 ARQUITECTURA TECNOLÓGICA

ORIENTAR ESTRUCTURA A
PRODUCTOS/PROCESOS
| TRIBU | Capacity Management, Solutioning y Comercial |          | Ingresos |
| ----- | -------------------------------------------- | -------- | -------- |
| KPI   | Capitas                                      | Capitas  |          |
Tiempo Rentabilidad Capitas Facturación Cobranzas Retenciones
|     | directas | corporate |     |
| --- | -------- | --------- | --- |
Comercialización (Multi Canal), Venta Asistida, Prospectos,  Afiliaciones, Gestión de Aportes, Facturación, Cobranza, Cálculo de
PROCESOS
Capacity Planning, Macro Solutioning, innova Comisiones y Contabilidad
PRODUCTO
SGI-CRM. Volcalcom Afilmed, Integral, SGU Ingresos, (Mediahome)

MODELOS OPERATIVOS
ORIENTADOS A PRODUCTOS
TRIBU MVP
LIDER PROYECTO LIDER TRIBU ARQUITECTO SOLUCIÓN DEVOPS ANALISTA FUNCIONAL
SRETPAHC
SQUAD CARRITO SQUAD CLIENTES SQUAD PEDIDOS SQUAD STOCK
PO
TECNICHAL PRODUCT DESIGNER
TECH LEAD
FULL STACK DEVELOPER
TESTER

MODELO OPERATIVO
PRACTICAS
MODELO DE GOBIERNO Y PERFORMANCE
OPS
ORGANIZACIÓN Y GESTIÓN DE PERSONAS
PROCESOS Y HERRAMIENTAS
PRODUCT DESIGN MICROSERVICE DEVELOPMENT CONTINUOUS TESTING CONTINUOUS DELIVERY OBSERVABILITY
● Product Inception ● Boilerplate Artifact ● Unit Testing ● Deployment Pipelines ● Business & Operation
Metrics Collection (SLI/O/A)
● Product Vision Board ● Source Control Flows ● Contract Testing ● Docker Registry Management
● Auto-Scaling Configuration
● Release Planning ● Continuous Integration Pipeline ● Integration Test ● Replica-Set & Deployment
Units Configurations ● Distributed Monitoring
● User Story Mapping ● Version Management ● Functional Test
Deployment Units ● Chaos Engineering
● Product Monitoring ● Regression Test
● Planned Outage
● KPI & Squads Performance ● Performance and Load Testing
Metrics ● Emergency Handling

AGENDA
Modelos Operativos
EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
SRE Intro
Kubernetes

DEVOPS TOPOLOGY
DEVS DEVOPS OPS DEVS DEVOPS SRE OPS
TYPE 8: CONTAINER-DRIVEN COLLABORATION TYPE 7: SRE TEAM (GOOGLE MODEL)
Los contenedores generan un contract-first approach entre Dev y Ops al encapsular los El equipo de desarrollo realiza una transferencia al equipo que ejecuta el software, el equipo
requisitos de implementación y tiempo de ejecución de una aplicación en un de Site Reliability Engineering (SRE). En este modelo, los equipos de desarrollo deben
contenedor. El contenedor actúa como un límite en las responsabilidades de Dev y Ops. proporcionar evidencia de prueba (registros, métricas, etc.) al equipo de SRE que demuestre
El Devops debe garantizar que el contenedor utilice una imagen homologada: acorde a que su software es lo suficientemente bueno como para ser respaldado por el equipo de
los lineamientos del entorno de ejecución, libre vulnerabilidades y firmada. SRE. Éste puede rechazarlo.

SITE RELIABILITY ENGINEERING
ES LO QUE PASA SI UN DEVELOPER DISEÑA UN TEAM DE OPERACIONES
SRE, creado por Google, son las actividades
históricamente realizadas por Operaciones pero
realizado por ingenieros que prefieren automatizar
completamente la infraestructura.
SRE BUSCA MEJORAR LA CONFIABILIDAD DE IT A
TRAVÉS DE MINIMIZAR EL TRABAJO MANUAL
NECESITADO PARA LA OPERACIÓN

MODELO OPERATIVO CLOUD
SQUAD SRE
| FEATURE SQUAD 1 |     | FEATURE SQUAD 2 |     | FEATURE SQUAD N |        |
| --------------- | --- | --------------- | --- | --------------- | ------ |
| DEVOPS          |     | DEVOPS          |     |                 | DEVOPS |
T O O L I N G
|     | KPIs |     | SERVICES | PRACTICES |     |
| --- | ---- | --- | -------- | --------- | --- |
- Performance - Automation Framework  - Know the Service Level - Stuff Happens
- Uptime - Self Service Infrastructure  - Embrace Risk - Automate [Almost] Everything
- Reliable Releases
|     | - Minimal Cost per Service |     | - Logging & Metrics  | - Eliminate Toil |     |
| --- | -------------------------- | --- | -------------------- | ---------------- | --- |
- Keep it Simple
|     | - Deployability |     | Monitoring & Reporting  | - Know What's Broken  |     |
| --- | --------------- | --- | ----------------------- | --------------------- | --- |
SRE SQUAD - Chaos Engineering
|     |     |     | - Scaling | and Why |     |
| --- | --- | --- | --------- | ------- | --- |
- Know the Service Level

PRÁCTICAS
| AUTOMATIZA | INVOLUCRA A        | DOCUMENTA |
| ---------- | ------------------ | --------- |
| TODO       | OPERACIONES EN EL  | EL DISEÑO |
DISEÑO
VERSIONAR ANTES DE MODIFICAR
TODO MEDÍ

CASOS DE IMPLEMENTACIÓN
ALGUNOS CASOS EN ESTOS DOS ÚLTIMOS AÑOS
|     | UBER |     | ING RETAIL |
| --- | ---- | --- | ---------- |
Nov 16’ -
Sept 17’ -
Mar 16’ - Pilot Chapter -
Global SRE
Prometheus
Sept 16’ -
Abril 17’ -
BizDevops On
Tooling
| 30                     | 640               | Call                     |     |
| ---------------------- | ----------------- | ------------------------ | --- |
| Engineers for every    | Servers for every |                          |     |
| SRE Engineer           | SRE Engineer      |                          |     |
| TWO TYPES OF SRE TEAMS |                   | DevOps Role vs SRE Role  |     |
EMBEDDED SRE  INFRASTRUCTURE AT  BIZDEVOPS EN  CHATOPS, MATTER
TEAMS (VERTICAL) LARGE SRE TEAMS  TRIBUS Y SQUADS  MOST, SRE
|     | (HORIZONTAL) | DE NEGOCIO | PROMETHEUS |
| --- | ------------ | ---------- | ---------- |

AGENDA
Modelos Operativos
EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
SRE Intro
Kubernetes

“Kubernetes is an open-source
system for automating deployment,
scaling, and management of
containerized applications.”
- kubernetes.io
SETENREBUK Principle:
● Desired States and IasCode
● Orchestration
● Monitor
● Provisioning
● Auto-scaling
● Load balancing
● Rolling Updates
● No Vendor
●

IP
Address
El Pod es la unidad de trabajo fundamental en
Kubernetes, que especifica un único
pod
contenedor o grupo de contenedores de
comunicación que se despliegan juntos.
● Conjunto de Containers
● Posee una IP Interna
● Puede tener volumen persistente
container vol
DOP

Un replica set es responsable de desplegar el
número especificado de copias de pod
(réplicas) en el clúster.
IP
Address
pod
container
TES
ACILPER
replica set
IP
Address
pod
vol container vol

Un Deployment define un estado deseado
para el grupo lógico de pods y conjuntos de
réplicas. Crea nuevos recursos o reemplaza
los recursos existentes, si es necesario. Una
implementación puede actualizarse,
implementarse o revertirse. Un caso de uso
práctico para una implementación es abrir
un conjunto de réplicas y pods, luego
actualizar la implementación para volver a
crear los pods (por ejemplo, para usar una
nueva imagen). Más tarde, la
IP
Address implementación puede revertirse a una
revisión anterior si la implementación
actual no es estable.
pod
TNEMYOLPED
deployment
replica set
IP
Address
pod

apiVersion: extensions/v1beta1
kind: Deployment
metadata:
name: demo
labels:
app: demo
spec:
replicas: 2
selector:
matchLabels:
app: demo
template:
metadata:
labels:
app: demo
spec:
containers:
- name: demo
image: cloudnatived/demo:2.1.1
ports:
IP
Address
- containerPort: 8888
- CPUSET: 100
- RAM;: 323
pod
TNEMYOLPED
deployment
replica set
IP
Address
pod

Un service utiliza un selector para definir
un grupo lógico de pods y define una
política para acceder a dichos grupos
lógicos. Debido a que los Pods no son
stateful, los pods reales que se están
ejecutando pueden cambiar. Un cliente que
usa uno o más contenedores dentro de un
pod no debería tener que saber con qué pod
específico trabaja, especialmente si hay
varios pod (réplicas).
IP
Address
pod
ECIVRES
Service
node
node
IP
Address
pod

En Kubernetes, un Ingress es un objeto que
permite el acceso a sus servicios de
Kubernetes desde fuera del clúster de
Kubernetes. Esto le permite consolidar las
reglas de enrutamiento en un solo recurso.
SSERGNI
ingress
Service
node node
IP
Address
IP
Address
pod pod

USER INTERFACE
SETENREBUK
|     | CLIENT |     |     | CLI |     | KUBECTL |
| --- | ------ | --- | --- | --- | --- | ------- |
KUBERNETES MASTER
Es un sistema de código abierto para la automatización del
| API SERVER | SCHEDULER | CONTROLLER MANAGER |     |     |     | ETCD |
| ---------- | --------- | ------------------ | --- | --- | --- | ---- |
despliegue, escalamiento y manejo de aplicaciones en
contenedores  que fue originalmente diseñado por Google y
| WORKER NODE 1 |     |     |     | WORKER NODE 2 |     |     |
| ------------- | --- | --- | --- | ------------- | --- | --- |
donado a la Cloud Native Computing Foundation que permite
adaptarse a cualquier Cloud Provider.
| POD 1       | POD 2 POD 3 |     | POD 1 |             | POD 2 | POD 3 |
| ----------- | ----------- | --- | ----- | ----------- | ----- | ----- |
| Container 1 |             |     |       | Container 1 |       |       |
Container 1 Container 1
| Container 2 | Container 1 |     |     | Container 2 |     | Container 1 |
| ----------- | ----------- | --- | --- | ----------- | --- | ----------- |
Container 2 Container 2
| Container 3 |            |     |         | Container 3 |            |     |
| ----------- | ---------- | --- | ------- | ----------- | ---------- | --- |
|             | DOCKER     |     |         | DOCKER      |            |     |
| KUBELET     | KUBE PROXY |     | KUBELET |             | KUBE PROXY |     |

USER INTERFACE
Kube-apiserver
This is the frontend server for the control plane,
| ENALP LORTNOC |     | CLIENT |     | CLI | KUBECTL |     |
| ------------- | --- | ------ | --- | --- | ------- | --- |
handling API requests.
KUBERNETES MASTER etcd
API SERVER SCHEDULER CONTROLLER MANAGER ETCD This is the database where Kubernetes stores all
its information: what nodes exist, what resources
exist on the cluster, and so on.
|     | WORKER NODE 1 |     | WORKER NODE 2 |     |     |     |
| --- | ------------- | --- | ------------- | --- | --- | --- |
kube-scheduler
|     | POD 1 | POD 2 POD 3 | POD 1 | POD 2 | POD 3 |     |
| --- | ----- | ----------- | ----- | ----- | ----- | --- |
This decides where to run newly created Pods.
|     | Container 1 |     |     | Container 1 |     |     |
| --- | ----------- | --- | --- | ----------- | --- | --- |
Container 1 Container 1
|     | Container 2 | Container 1 |     | Container 2 | Container 1 |     |
| --- | ----------- | ----------- | --- | ----------- | ----------- | --- |
Container 2 Container 2
|     | Container 3 |        |     | Container 3 |     | kube-controller-manager |
| --- | ----------- | ------ | --- | ----------- | --- | ----------------------- |
|     |             | DOCKER |     | DOCKER      |     |                         |
This is responsible for running resource
KUBELET KUBE PROXY KUBELET KUBE PROXY controllers, such as Deployments.
●

USER INTERFACE
kubelet
This is responsible for driving the container
| ENALP LORTNOC |     |     | CLIENT |     |     | CLI |     | KUBECTL |     |
| ------------- | --- | --- | ------ | --- | --- | --- | --- | ------- | --- |
runtime to start workloads that are scheduled on
the node, and monitoring their status.
KUBERNETES MASTER
kube-proxy
|     | API SERVER |     | SCHEDULER | CONTROLLER MANAGER |     |     |     | ETCD |     |
| --- | ---------- | --- | --------- | ------------------ | --- | --- | --- | ---- | --- |
This does the networking magic that routes
requests between Pods on different nodes, and
|     |     | WORKER NODE 1 |     |     |     | WORKER NODE 2 |     |     | between Pods and the internet. |
| --- | --- | ------------- | --- | --- | --- | ------------- | --- | --- | ------------------------------ |
Container runtime
|     | POD 1       |     | POD 2 POD 3 |     | POD 1       |             | POD 2 | POD 3 |     |
| --- | ----------- | --- | ----------- | --- | ----------- | ----------- | ----- | ----- | --- |
|     | Container 1 |     |             |     |             | Container 1 |       |       |     |
|     |             |     | Container 1 |     | Container 1 |             |       |       |     |
Container 2 Container 1 Container 2 Container 1 This actually starts and stops containers and
|     |     |     | Container 2 |     | Container 2 |     |     |     |     |
| --- | --- | --- | ----------- | --- | ----------- | --- | --- | --- | --- |
Container 3 Container 3 handles their communications. Usually Docker, but
Kubernetes supports other container runtimes,
|     |     | DOCKER |     |     |     | DOCKER |     |     |     |
| --- | --- | ------ | --- | --- | --- | ------ | --- | --- | --- |
such as rkt and CRI-O.
|     |     | KUBELET | KUBE PROXY |     | KUBELET |     | KUBE PROXY |     |     |
| --- | --- | ------- | ---------- | --- | ------- | --- | ---------- | --- | --- |

SOTEJBO SORTO
| namespc | configmap | job |
| ------- | --------- | --- |
sts
daemon set
| quota | limits | secret |
| ----- | ------ | ------ |

EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
KUBERNETES - DEPLOYMENTS
Deployments
Drive current state towards desired state
app: hello
replicas: 1
Pod
hello
Node1 Node2 Node3

EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
KUBERNETES - DEPLOYMENTS
Deployments
Drive current state towards desired state
app: hello
replicas: 3
Pod
hello
Node1 Node2 Node3

KUBERNETES - DEPLOYMENTS
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Deployments
Drive current state towards desired state
app: hello
replicas: 3
|       | Pod   |       | Pod   |       | Pod   |
| ----- | ----- | ----- | ----- | ----- | ----- |
|       | hello |       | hello |       | hello |
| Node1 |       | Node2 |       | Node3 |       |

KUBERNETES - DEPLOYMENTS
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Deployments
Drive current state towards desired state
app: hello
replicas: 3
| Pod | Pod |     |
| --- | --- | --- |
hello hello
| Node1 | Node2 | Node3 |
| ----- | ----- | ----- |

EVITAN
DUOLC
SARUTCETIUQRA
ED
OSRUC
KUBERNETES - DEPLOYMENTS
Deployments
Drive current state towards desired state
app: hello
replicas: 3
Pod Pod
Pod
hello hello
hello
Node1 Node2 Node3

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    |       | Pod         |       | Pod         |
| ----- | ------ | ----- | ----------- | ----- | ----------- |
|       | app v1 |       | apghpo svt1 |       | apghpo svt1 |
| Node1 |        | Node2 |             | Node3 |             |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    |       | Pod         | Pod    |       | Pod         |
| ----- | ------ | ----- | ----------- | ------ | ----- | ----------- |
|       | app v1 |       | apghpo svt1 | app v2 |       | apghpo svt1 |
| Node1 |        | Node2 |             |        | Node3 |             |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    |       | Pod         | Pod    |       | Pod         |
| ----- | ------ | ----- | ----------- | ------ | ----- | ----------- |
|       | app v1 |       | apghpo svt1 | app v2 |       | apghpo svt1 |
| Node1 |        | Node2 |             |        | Node3 |             |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 |       | apghpo svt1 | app v2 |       |
| Node1 |        | Node2 |             |        | Node3 |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 | app v2 |       | apghpo svt1 | app v2 |       |
| Node1 |        |        | Node2 |             |        | Node3 |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 | app v2 |       | apghpo svt1 | app v2 |       |
| Node1 |        |        | Node2 |             |        | Node3 |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
|       | Pod    | Pod    |       | Pod    |       |
| ----- | ------ | ------ | ----- | ------ | ----- |
|       | app v1 | app v2 |       | app v2 |       |
| Node1 |        |        | Node2 |        | Node3 |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
| Pod    | Pod    | Pod    |       | Pod    |       |
| ------ | ------ | ------ | ----- | ------ | ----- |
| app v2 | app v1 | app v2 |       | app v2 |       |
| Node1  |        |        | Node2 |        | Node3 |

ROLLING UPDATES
EVITAN DUOLC SARUTCETIUQRA ED OSRUC
Service
| Pod    | Pod    |       | Pod    |       |
| ------ | ------ | ----- | ------ | ----- |
| app v2 | app v2 |       | app v2 |       |
| Node1  |        | Node2 |        | Node3 |

Muchas gracias
