ADS

Unidad 1: Diseño Conceptual de
Arquitecturas

Atributos de Calidad

1

ATRIBUTOS DE CALIDAD

S
D
A
-
A
B
T
I

Los atributos de calidad, no funcionales, son los aspectos del sistemas, que en general, no
afectan directamente a la funcionalidad necesitada, sino que deﬁnen la calidad y las
características que el sistemas debe soportar. Pueden ser determinísticos o probabilísticos,
generalmente poseen números.

Usabilidad

Seguridad

Modificabilidad

Disponibilidad

Rendimiento

Testabilidad

ESCENARIOS

S
D
A
-
A
B
T
I

RENDIMIENTO

S
D
A
-
A
B
T
I

Es el grado en el cual el sistema o componente lleva a cabo una
funcionalidad especíﬁca dada una restricción de velocidad, precisión, etc. y
el uso eﬁciente de los recursos

● Tiempo de respuesta (Response Time)
● Rendimiento (Throughput)
● Escalabilidad
● Predictibilidad
● Recursos de Hardware
● Carga Pico

RENDIMIENTO

S
D
A
-
A
B
T
I

Ej. Los usuarios inician 1.000 transacciones X, por minuto  bajo
condiciones normales, de 9 a 18:00hs, el sistema debe procesarlas
(resultado en pantalla) en una latencia menor a 3 segundos

Elemento

Descripción

Origen del Estímulo.

Usuarios. Deﬁnir el tipo de Usuario si es necesario.

Estimulo.

Ambiente.

Inicio de Tx X. Probabilístico. 1.000 tx por minuto

Procesamiento Normal. De 9 a 18. Carga Normal.

Componentes.

Todo el Sistema

Respuesta.

Transacción procesada

Medida de la Respuesta.

la latencia debe ser menor a 3 segundos

DISPONIBILIDAD

S
D
A
-
A
B
T
I

Es el grado de operabilidad de un sistema o componente

Es importante diferenciar entre desperfecto/error (fault) y falla
(failure), el desperfecto puede provocar una falla, pero si no es
controlado. Las fallas son observables, los desperfectos, en general, no.

Disponibilidad (%) =

Tiempo medio entre fallas

Tiempo medio entre fallas + Tiempo medio de reparación

DISPONIBILIDAD

S
D
A
-
A
B
T
I

Ej. “Los usuarios realizan el inicio de sesion, mediante el componente de
login bajo condiciones normales, de 9 a 18:00hs, el servicio debe estar
disponible el 99,99% de las veces”

Elemento

Origen del Estímulo.

Estimulo.

Ambiente.

Componentes.

Respuesta.

Descripción

Usuario ﬁnal

Inicio de Sesion

Procesamiento Normal. De 9 a 18. Carga Normal.

Pantalla de Login

Servicio disponible

Medida de la Respuesta.

99,99% de las veces

MODIFICABILIDAD

S
D
A
-
A
B
T
I

Es el grado de facilidad que tiene un sistema para ser modiﬁcado, ya sea
para agregar nuevas funcionalidades, como para modiﬁcar las existentes
(mantenibilidad). Tomando facilidad como costo y tiempo.

Se podrían agrupar en:

● Maintainability: Relacionado con la resolución de problemas
● Extensibility: Permitir extender el software con nuevas

funcionalidades

● Restructuring: Relacionado con la reorganización y alocaciones de

módulos.

● Interoperability: Relacionado con la integración con otros Sistemas

MODIFICABILIDAD

S
D
A
-
A
B
T
I

Ej. “Un stakeholder desea que el sistema publique algún servicio existente para ser
consumido por otra aplicación (y no por pantalla) luego de que el sistema esté en
su primera release de producción y el tiempo de desarrollo no supere los 14 días
desde la aprobación del Change Request.”

Elemento

Descripción

Origen del Estímulo.

Stakeholder

Estimulo.

Ambiente.

Agregar nueva funcionalidad

Etapa de mantenimiento

Componentes.

Core Services e Interfaces

Respuesta.

Cambio realizado correctamente implementado

Medida de la Respuesta.

No supere 14 días.

USABILIDAD

S
D
A
-
A
B
T
I

Es el grado de facilidad que tiene el sistema para ser operado por los
usuarios.

Relacionado con:
● Facilidad de usar y recordar
● Aprendizaje y Ayuda
● Simplicidad y Consistencia
● Prevención de errores
● Eﬁciencia en la ejecución de las tareas.

TESTABILIDAD

S
D
A
-
A
B
T
I

Es el grado de facilidad que tiene un sistema para ser probada en su
completitud, ya sea unitariamente, integración, aceptación y regresión

● El 40% del costo de un proyecto es consumido por el testing
● Cuanto mejor podamos acelerar y completar las tareas de testeo,

tendería a minimizar el costo y los tiempos de testeo.

● Es importante tener en cuenta que decisiones arquitectónicas pueden
lograr bajar los tiempos de testeo, pero hay que tener en cuenta la
complejidad y lo que impacta esa decisión en la construcción.

SEGURIDAD

S
D
A
-
A
B
T
I

Es el grado sobre la habilidad del sistema para resistir usos no autorizados
mientras sigue proveyendo sus servicios a los usuarios legítimos.

Se puede caracterizar de la siguiente manera:
● No Repudio
● Conﬁdencialidad
● Integridad
● Disponibilidad
● Auditoria

ATRIBUTOS DE CALIDAD

S
D
A
-
A
B
T
I

● La clasiﬁcación planteada no es estricta, todo lo contrario, es simplemente

una buena manera de agrupar, pero no la única.

● Clasiﬁcar es siempre una buena práctica desde la arquitectura, con el

objetivo de atacar los problemas de manera más ordenada.

● Existen otros atributos de calidad, que también podrían clasiﬁcarse, como:

○ Portabilidad
○ Escalabilidad
○ Auditoria o Logging

● No importa tanto la terminología como la capacidad de comunicar conceptos.
Si hay problemas de nomenclatura o clasiﬁcación, debemos ser capaces de
entender el problema para luego resolverlo, tomando las decisiones
arquitecturales correctas.

ADMINISTRACION Y SISTEMAS

PREGUNTAS?

14


