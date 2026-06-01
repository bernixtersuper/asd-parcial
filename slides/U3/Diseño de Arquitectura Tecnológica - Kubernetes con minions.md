Arquitectura de la
Tecnología Informática
04 - Kubernetes

AGENDA
INTRO - CONTAINERS
KUBERNETES
PRINCIPALES
ABSTRACCIONES
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

VMs - CONTAINERS

CONTAINERS

CONTAINERS - K8s

KUBERNETES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
| Es un sistema de código abierto para la  |     |     | USER INTERFACE |     |     |     |     |     |
| ---------------------------------------- | --- | --- | -------------- | --- | --- | --- | --- | --- |
automatización del despliegue, escalamiento y
|     |     | CLIENT |     |     |     | CLI |     | KUBECTL |
| --- | --- | ------ | --- | --- | --- | --- | --- | ------- |
manejo de aplicaciones en contenedores  que fue
originalmente diseñado por Google y donado a la
KUBERNETES MASTER
Cloud Native Computing Foundation que permite
|     | API SERVER | SCHEDULER |     | CONTROLLER MANAGER |     |     |     | ETCD |
| --- | ---------- | --------- | --- | ------------------ | --- | --- | --- | ---- |
adaptarse a cualquier Cloud Provider.
● Orchestration
● Monitor
|     | WORKER NODE 1 |     |     |     |     | WORKER NODE 2 |     |     |
| --- | ------------- | --- | --- | --- | --- | ------------- | --- | --- |
● Provisioning
● Auto-scaling
| ● Load balancing | POD 1 | POD 2 | POD 3 |     | POD 1 |     | POD 2 | POD 3 |
| ---------------- | ----- | ----- | ----- | --- | ----- | --- | ----- | ----- |
● Rolling Updates(B & G Depl.)
|              | Container 1 |             |             |     |             | Container 1 |            |             |
| ------------ | ----------- | ----------- | ----------- | --- | ----------- | ----------- | ---------- | ----------- |
| ● No vendor? |             |             | Container 1 |     | Container 1 |             |            |             |
|              | Container 2 | Container 1 |             |     |             | Container 2 |            | Container 1 |
|              |             |             | Container 2 |     | Container 2 |             |            |             |
| ● Managed    | Container 3 |             |             |     |             | Container 3 |            |             |
|              |             | DOCKER      |             |     |             | DOCKER      |            |             |
|              | KUBELET     | KUBE PROXY  |             |     | KUBELET     |             | KUBE PROXY |             |

KUBERNETES - CTRL PLANE
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
| Kube-apiserver |     | USER INTERFACE |     |     |     |     |
| -------------- | --- | -------------- | --- | --- | --- | --- |
This is the frontend server for the control plane,
| handling API requests. |     | CLIENT |     |     | CLI | KUBECTL |
| ---------------------- | --- | ------ | --- | --- | --- | ------- |
etcd
KUBERNETES MASTER
This is the database where Kubernetes stores all
its information: what nodes exist, what resources
|     | API SERVER | SCHEDULER | CONTROLLER MANAGER |     |     | ETCD |
| --- | ---------- | --------- | ------------------ | --- | --- | ---- |
exist on the cluster, and so on.
kube-scheduler
|     | WORKER NODE 1 |     |     | WORKER NODE 2 |     |     |
| --- | ------------- | --- | --- | ------------- | --- | --- |
This decides where to run newly created Pods.
|     | POD 1 | POD 2 POD 3 |     | POD 1 | POD 2 | POD 3 |
| --- | ----- | ----------- | --- | ----- | ----- | ----- |
kube-controller-manager
|     | Container 1 |     |     |     | Container 1 |     |
| --- | ----------- | --- | --- | --- | ----------- | --- |
Container 1 Container 1
This is responsible for running resource  Container 2 Container 1 Container 2 Container 1
Container 2 Container 2
|     | Container 3 |     |     |     | Container 3 |     |
| --- | ----------- | --- | --- | --- | ----------- | --- |
controllers, such as Deployments.
|     |         | DOCKER     |     |         | DOCKER     |     |
| --- | ------- | ---------- | --- | ------- | ---------- | --- |
|     | KUBELET | KUBE PROXY |     | KUBELET | KUBE PROXY |     |

KUBERNETES - DATA PLANE
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
| kubelet |     |     | USER INTERFACE |     |     |     |     |
| ------- | --- | --- | -------------- | --- | --- | --- | --- |
This is responsible for driving the container
runtime to start workloads that are scheduled on  CLIENT CLI KUBECTL
the node, and monitoring their status.
kube-proxy
KUBERNETES MASTER
This does the networking magic that routes
|     | API SERVER | SCHEDULER |     | CONTROLLER MANAGER |     |     | ETCD |
| --- | ---------- | --------- | --- | ------------------ | --- | --- | ---- |
requests between Pods on different nodes, and
between Pods and the internet.
Container runtime
|     | WORKER NODE 1 |     |     |     | WORKER NODE 2 |     |     |
| --- | ------------- | --- | --- | --- | ------------- | --- | --- |
This actually starts and stops containers and
handles their communications. Usually Docker,  POD 1 POD 2 POD 3 POD 1 POD 2 POD 3
but Kubernetes supports other container
|                                  | Container 1 |             |             |     |             | Container 1 |             |
| -------------------------------- | ----------- | ----------- | ----------- | --- | ----------- | ----------- | ----------- |
| runtimes, such as rkt and CRI-O. |             |             | Container 1 |     | Container 1 |             |             |
|                                  | Container 2 | Container 1 |             |     |             | Container 2 | Container 1 |
|                                  |             |             | Container 2 |     | Container 2 |             |             |
|                                  | Container 3 |             |             |     |             | Container 3 |             |
|                                  |             | DOCKER      |             |     |             | DOCKER      |             |
|                                  | KUBELET     | KUBE PROXY  |             |     | KUBELET     | KUBE PROXY  |             |

KUBERNETES - PODS
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
PODS USER INTERFACE
El Pod es la unidad de trabajo fundamental en
Kubernetes, que especifica un único contenedor o  CLIENT CLI KUBECTL
grupo de contenedores de comunicación que se
despliegan juntos.
KUBERNETES MASTER
Conjunto de Containers
| API SERVER | SCHEDULER | CONTROLLER MANAGER |     |     | ETCD |
| ---------- | --------- | ------------------ | --- | --- | ---- |
Posee una IP Interna
Puede tener volumen persistente
| WORKER NODE 1 |             |     | WORKER NODE 2 |             |       |
| ------------- | ----------- | --- | ------------- | ----------- | ----- |
| POD 1         | POD 2 POD 3 |     | POD 1         | POD 2       | POD 3 |
| Container 1   |             |     |               | Container 1 |       |
Container 1 Container 1
| Container 2 | Container 1 |     |     | Container 2 | Container 1 |
| ----------- | ----------- | --- | --- | ----------- | ----------- |
Container 2 Container 2
| Container 3 |            |     |         | Container 3 |     |
| ----------- | ---------- | --- | ------- | ----------- | --- |
|             | DOCKER     |     |         | DOCKER      |     |
| KUBELET     | KUBE PROXY |     | KUBELET | KUBE PROXY  |     |

KUBERNETES - DEPLOYMENTS
Deployment
This is responsible for driving the container
runtime to start workloads that are scheduled on
the node, and monitoring their status.
ReplicaSet
A ReplicaSet’s purpose is to maintain a stable set
of replica Pods running at any given time. As
such, it is often used to guarantee the availability
of a specified number of identical Pods.
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

KUBERNETES - DEPLOYMENTS
apiVersion: extensions/v1beta1
kind: Deployment
metadata:
name: demo
labels:
app: demo
spec:
replicas: 1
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
image: cloudnatived/demo:hello
ports:
- containerPort: 8888
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

KUBERNETES - DEPLOYMENTS
Deployments
Drive current state towards desired state
app: hello
replicas: 1
Pod
hello
Node1 Node2 Node3
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

KUBERNETES - DEPLOYMENTS
Deployments
Drive current state towards desired state
app: hello
replicas: 3
Pod
hello
Node1 Node2 Node3
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

KUBERNETES - DEPLOYMENTS
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Deployments
Drive current state towards desired state
app: hello
replicas: 3
|       | Pod   |       | Pod   |       | Pod   |
| ----- | ----- | ----- | ----- | ----- | ----- |
|       | hello |       | hello |       | hello |
| Node1 |       | Node2 |       | Node3 |       |

KUBERNETES - DEPLOYMENTS
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Deployments
Drive current state towards desired state
app: hello
replicas: 3
| Pod | Pod |     |
| --- | --- | --- |
hello hello
| Node1 | Node2 | Node3 |
| ----- | ----- | ----- |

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
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

SERVICES
Services
An abstract way to expose an application running
on a set of Pods as a network service.
With Kubernetes you don’t need to modify your
application to use an unfamiliar service discovery
mechanism. Kubernetes gives Pods their own IP
addresses and a single DNS name for a set of
Pods, and can load-balance across them.
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

SERVICES
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    |       | Pod         |       | Pod         |
| ----- | ------ | ----- | ----------- | ----- | ----------- |
|       | app v1 |       | apghpo svt1 |       | apghpo svt1 |
| Node1 |        | Node2 |             | Node3 |             |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    |       | Pod         | Pod    |       | Pod         |
| ----- | ------ | ----- | ----------- | ------ | ----- | ----------- |
|       | app v1 |       | apghpo svt1 | app v2 |       | apghpo svt1 |
| Node1 |        | Node2 |             |        | Node3 |             |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    |       | Pod         | Pod    |       | Pod         |
| ----- | ------ | ----- | ----------- | ------ | ----- | ----------- |
|       | app v1 |       | apghpo svt1 | app v2 |       | apghpo svt1 |
| Node1 |        | Node2 |             |        | Node3 |             |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 |       | apghpo svt1 | app v2 |       |
| Node1 |        | Node2 |             |        | Node3 |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 | app v2 |       | apghpo svt1 | app v2 |       |
| Node1 |        |        | Node2 |             |        | Node3 |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    | Pod    |       | Pod         | Pod    |       |
| ----- | ------ | ------ | ----- | ----------- | ------ | ----- |
|       | app v1 | app v2 |       | apghpo svt1 | app v2 |       |
| Node1 |        |        | Node2 |             |        | Node3 |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
|       | Pod    | Pod    |       | Pod    |       |
| ----- | ------ | ------ | ----- | ------ | ----- |
|       | app v1 | app v2 |       | app v2 |       |
| Node1 |        |        | Node2 |        | Node3 |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
| Pod    | Pod    | Pod    |       | Pod    |       |
| ------ | ------ | ------ | ----- | ------ | ----- |
| app v2 | app v1 | app v2 |       | app v2 |       |
| Node1  |        |        | Node2 |        | Node3 |

ROLLING UPDATES
ACIGÓLONCET ARUTCETIUQRA ED OÑESID
Service
| Pod    | Pod    |       | Pod    |       |
| ------ | ------ | ----- | ------ | ----- |
| app v2 | app v2 |       | app v2 |       |
| Node1  |        | Node2 |        | Node3 |

CONFIG & SECRETS
ConfigMap
ConfigMaps allow you to decouple
configuration artifacts from image content
to keep containerized applications portable.
Secret
A Secret is an object that contains a small
amount of sensitive data such as a
password, a token, or a key. Such
information might otherwise be put in a Pod
specification or in an image; putting it in a
Secret object allows for more control over
how it is used, and reduces the risk of
accidental exposure.
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

INGRESS (deprecado por Gateway)
En Kubernetes, un Ingress es un objeto que permite el
acceso a sus servicios de Kubernetes desde fuera del
clúster de Kubernetes. Esto le permite consolidar las
reglas de enrutamiento en un solo recurso.
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

GATEWAY (APIs)
En Kubernetes, un Gateway es un objeto que permite
administrar el ciclo de vida del acceso a sus servicios
de Kubernetes desde fuera del clúster de Kubernetes.
Esto le permite consolidar las reglas de enrutamiento en
un solo recurso.
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

GATEWAY
ACIGÓLONCET
ARUTCETIUQRA
ED
OÑESID

Muchas gracias
