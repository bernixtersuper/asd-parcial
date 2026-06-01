Unidad 1: Diseño conceptual de arquitectura
Introducción a la arquitectura de software
El arquitecto es el que conoce del negocio y la tecnología que hay detrás.
Arquitectura de software: Una arquitectura es el conjunto de decisiones significativas
sobre la organización de un sistema de software que define los principios que guían el
desarrollo, los componentes principales del sistema, sus responsabilidades y la forma en
que se interrelacionan.
Decisiones que debe tomar un arquitecto:
- metodologías → procesos
- diseño de componentes → estilo de arquitectura, comunicación, gestión de los
datos, infraestructura
- funcionalidad vs tecnología
Es el diseño estratégico del más alto nivel (no entra tanto en detalle). Hay que ir desde lo
más general a lo más particular. Establece el ecosistema de módulos y componentes de la
aplicación, además de la infraestructura y las decisiones organizacionales para poder
construir la arquitectura.
Las decisiones de arquitectura son las que:
- afectan a muchas partes del sistema
- son difíciles de cambiar
- deben tomarse de temprano
Dependiendo de mi dominio de acción es lo que voy a hacer como arquitecto. Hay tipos de
arquitectura:
- empresarial → la principal, engloba a todas las otras
- de software (aplicativa) → es la de aplicación. como están las diferentes capas
- de integración → como las distintas aplicaciones se comunican entre sí
- de sistema (infraestructura) → disposición de los nodos, artefactos de red
Vistas y perspectivas (viewpoints)
VIEWPOINT: diferentes formas de comunicar una misma decisión tomada en un mismo
nivel. Define los propósitos, la audiencia objetivo y el contenido de una clase de vistas y
define los concerns que las vistas de esta clase va a enfocar.
Debe ser:
- funcional
- concurrencia
- desarrollo
- operacional
- despliegue
Un viewpoint es una perspectiva definida para analizar y representar un sistema según las
preocupaciones de un determinado grupo de personas. Es decir, establece qué aspectos

del sistema son relevantes, qué elementos deben mostrarse y con qué nivel de detalle. Por
ejemplo, un equipo técnico puede necesitar un viewpoint de infraestructura para ver
servidores, redes y bases de datos, mientras que un gerente de negocio puede necesitar un
viewpoint de procesos para entender cómo fluye una operación. El viewpoint no es el
diagrama en sí, sino la “forma de mirar” el sistema y las reglas sobre qué información incluir.
Una VISTA está basada en un viewpoint, comunica la resolución de un número de concerns
SAD (software architecture description) agrupa una enumeración de vistas.
Una view (vista) es la representación concreta de un sistema construida usando un
determinado viewpoint. Es decir, es el diagrama, modelo o visualización específica que
muestra ciertos componentes y relaciones del sistema según la perspectiva elegida. Por
ejemplo, si se utiliza un viewpoint de infraestructura, la view podría ser un diagrama que
muestre la VPC, subredes, servidores EC2 y bases de datos de una arquitectura en AWS
Proceso de arquitectura
Consiste en resolver un problema de negocio.
1. entender el problema
2. empiezo a tomar decisiones: ¿qué datos voy a manejar? ¿De qué tipo? ¿Quién va a
ser mi tipo de cliente? etc…
3. comunicar
4. construir prototipo
5. medir y validar la arquitectura
6. asegurarse
7. construir aplicacion
8. testing
El arquitecto se encarga del 1 al 6 (7 y 8 no)
Un SPOF (Single Point of Failure) es un componente de un sistema que, si falla, provoca la
caída total o parcial de todo el servicio porque no existe redundancia ni reemplazo
automático para ese componente.
Por ejemplo, si una aplicación tiene un solo servidor, una sola base de datos, o una única
conexión a internet, y cualquiera de esos elementos falla, toda la solución deja de funcionar.
Ese elemento es un SPOF. Se busca evitar SPOFs para mejorar la alta disponibilidad y la
resiliencia.
Entradas
En un proceso de arquitectura, las entradas son toda la información, requisitos, restricciones
y documentos que el arquitecto necesita para poder diseñar la solución.
- requerimientos funcionales y no funcionales (ofrecen mayor calidad al producto)
- futuros requerimientos (integración, escalabilidad, interoperabilidad y
adaptabilidad)
- influencias: cosas que me guían en el diseño (experiencia del arquitecto, tecnología
disponible, arquitectura de la empresa, patterns y activos)

- restricciones del negocio (lo que haga al negocio, ej dinero) y de la arquitectura
tecnológica
Diagrama de contexto
Muestra los escenarios funcionales.
Restricciones
Factores que limitan o influyen en las decisiones que puede tomar un arquitecto al diseñar
una solución.
- costos
- tiempos (reducir tiempos para probar un MVP)
- recursos (el dinero limita los recursos)
- geografía (la ubicación física puede afectar latencia, regulaciones, conectividad o
despliegue)
- regulación (ej GDPR, MIPAA,PCI-DSS,ISO - protección de datos, manejo de tarjetas
de crédito)
- arquitectura (la arquitectura existente puede limitar cambios futuros. ej migrar de
arquitectura monolítica a microservicios)
- conceptual integrity (que el sistema no parezca una mezcla desordenada de
tecnologías y decisiones contradictorias)
- deployability (facilidad con la que el sistema puede desplegarse, actualizarse o
instalarse)
- legacy integration (la necesidad de integrarse con sistemas antiguos)
- correctness (que el sistema haga correctamente lo que debe hacer) and
completeness (que cubra todos los requisitos necesarios y no falten funcionalidades
importantes)
- robustness (capacidad de tolerar fallas sin romperse fácilmente)
Influencias
- stakeholders
- organización
- entorno técnico
- experiencia del arquitecto
- arquitectura de la empresa
Drivers de arquitectura
Driver es algo que me motiva a diseñar una arquitectura. ej quiero acercar el negocio de las
criptomonedas a la gente. nos permiten modelar, comunicar y evaluar la arquitectura. suelen
ser los REQUERIMIENTOS más PRIORITARIOS de los STAKEHOLDERS.
IMPORTANTÍSIMO
Siempre vamos a tener que identificar atributos de calidad, drivers y restricciones.
Suele hacerse una tabla de atributos en la que incluímos: nombre, estímulo, respuesta del
estímulo y medida.

Escenarios
Los atributos de calidad se evalúan usando ESCENARIOS, que describen situaciones
concretas y medibles. Estos escenarios se construyen con 6 COMPONENTES agrupados
en 3 BLOQUES. Cada bloque tiene 2 conceptos.

|     | ESTÍMULO | AMBIENTE |     |     | RESPUESTA |
| --- | -------- | -------- | --- | --- | --------- |
|     |          |          |     |     |           |
Se define qué pasa y quién  Describe el contexto donde  Describe qué debería hacer
|     | lo provoca  | ocurre el escenario  |     | el sistema y cómo medimos  |     |
| --- | ----------- | -------------------- | --- | -------------------------- | --- |
si lo hizo bien
| ORIGEN DEL ESTÍMULO  |     | COMPONENTES  |     |     | RESPUESTA  |
| -------------------- | --- | ------------ | --- | --- | ---------- |
|                      |     |              |     |     |            |
Es quién genera la situación  Qué partes del sistema  Es el comportamiento
(ej un usuario, otro sistema,  están involucradas o  esperado del sistema (ej
un hacker)  afectadas (ej API, BD,  redirigir el tráfico, bloquear
|                            |           | frontend, load balancer)  |     | acceso, recuperar datos)  |               |
| -------------------------- | --------- | ------------------------- | --- | ------------------------- | ------------- |
|                            | ESTÍMULO  | CONTEXTO                  |     |                           | MEDIDA DE LA  |
|                            |           |                           |     |                           | RESPUESTA     |
| Es el evento concreto que  |           | En qué situación está el  |     |                           |               |
ocurre (ej llegan 10000  sistema cuando ocurre el  Es la métrica concreta (ej
requests simultaneos, se  estímulo (ej durante alta  responder en menos de 2
cae un servidor, se sube un  demanda, con una instancia  segundos, disponibilidad del
|     | archivo)  | caída, durante horario  |           | 99,9%, recuperación en  |                      |
| --- | --------- | ----------------------- | --------- | ----------------------- | -------------------- |
|     |           |                         | laboral)  |                         | menos de 5 minutos)  |

EJEMPLO: escenario de performance

Estímulo
Origen: usuarios
Estímulo: 5000 requests simultáneos
Ambiente
Componentes: API y base de datos
Contexto: horario pico
Respuesta
Respuesta: el sistema procesa las requests sin caerse
Medida: tiempo de respuesta menor a 2 segundos en el 95% de los casos

Atributos de calidad
Son aspectos del sistema que no afectan su funcionalidad directamente, lo que sí hacen es
moldear la calidad y las características que el sistema debe soportar. determinísticos o
probabilísticos
-  usabilidad
-  seguridad - que tan seguro se siente el usuario
-  rendimiento - que tan rápido anda el sistema
-  modificabilidad - que tan sencillo es añadir nuevos requerimientos
-  disponibilidad
-  testabilidad - que tan fácil es probar el software

Un atributo de calidad DETERMINÍSTICO es aquel cuyo comportamiento puede
garantizarse de manera exacta y predecible. Es decir, el sistema siempre cumple una
condición específica bajo ciertas condiciones dadas. Por ejemplo: “el sistema responde en
menos de 2 segundos”.
En cambio, un atributo de calidad PROBABILÍSTICO no se garantiza al 100%, sino que se
expresa en términos de probabilidad, porcentaje o nivel esperado de ocurrencia. Por
ejemplo: “el tiempo de respuesta será menor a 2 segundos en el 95% de las solicitudes”.
En sistemas reales, muchos atributos de calidad son probabilísticos porque dependen de
redes, hardware, carga de usuarios, fallas inesperadas, etc.
Hay diferentes tipos de atributos de calidad:
Rendimiento
El RENDIMIENTO es el grado en el cual el sistema o componente lleva a cabo una
funcionalidad específica dada una restricción y el uso eficiente de recursos.
Se usan MÉTRICAS para analizar el rendimiento de un sistema:
- RESPONSE TIME
- RENDIMIENTO (throughput) → mide cuántas operaciones puede procesar el
sistema en un período de tiempo. mide CAPACIDAD no velocidad
- ESCALABILIDAD → capacidad del sistema de seguir funcionando bien cuando
aumenta la carga (lo logro con mas servidores, auto scaling, distribución de carga)
- PREDICTIBILIDAD → que el sistema sea consistente y estable
- RECURSOS DE HARDWARE → uso eficiente
- CARGA PICO → comportamiento del sistema en momentos extremos de demanda
(ej hot sale, venta de entradas, inscripción materias sga)
Disponibilidad
La DISPONIBILIDAD es el grado de operabilidad de un sistema o componente
𝑇𝐼𝐸𝑀𝑃𝑂 𝑀𝐸𝐷𝐼𝑂 𝐸𝑁𝑇𝑅𝐸 𝐹𝐴𝐿𝐿𝐴𝑆
𝐷𝐼𝑆𝑃𝑂𝑁𝐼𝐵𝐼𝐿𝐼𝐷𝐴𝐷 =
𝑇𝐼𝐸𝑀𝑃𝑂 𝑀𝐸𝐷𝐼𝑂 𝐸𝑁𝑇𝑅𝐸 𝐹𝐴𝐿𝐿𝐴𝑆 + 𝑇𝐼𝐸𝑀𝑃𝑂 𝑀𝐸𝐷𝐼𝑂 𝐷𝐸 𝑅𝐸𝑃𝐴𝑅𝐴𝐶𝐼Ó𝑁
DESPERFECTO/ERROR (fault) FALLA (failure)
Es el problema interno que existe en el La falla ocurre cuando ese desperfecto
sistema o componente. Todavía no finalmente provoca un comportamiento
necesariamente impactó al usuario. incorrecto visible del sistema.
Es algo que “está mal” dentro del sistema. el error se manifiesta,
El sistema puede seguir funcionando el servicio deja de cumplir correctamente.
aunque el desperfecto exista.
EJEMPLOS:
EJEMPLOS: - la aplicación se cae,
- un bug en el código, - devuelve datos incorrectos,
- una memoria RAM dañada, - responde lento

El DESPERFECTO puede provocar una falla, pero si no es controlado. Las FALLAS son
observables, los desperfectos, en general, no.
Modificabilidad
Es el grado de facilidad que tiene un sistema para ser modificado, ya sea para agregar
nuevas funcionalidades, como para modificar las existentes (mantenibilidad). Tomando
facilidad como costo y tiempo.
Se puede hablar de modificabilidad en diferentes aspectos:
- MAINTAINABILITY: facilidad para encontrar y resolver problemas
- EXTENSIBILITY: facilidad para extender el software con nuevas funcionalidades
- RESTRUCTURING: facilidad para reorganizar módulos
- INTEROPERABILITY: facilidad para integrar otros sistemas
Usabilidad
Es el grado de facilidad que tiene el sistema para ser operado por los usuarios.
La usabilidad de un sistema está vinculada a:
- facilidad de usar y recordar
- aprendizaje y ayuda
- simplicidad y consistencia
- prevención de errores
- eficiencia en la ejecución de las tareas
Testabilidad
Es el grado de facilidad que tiene un sistema para ser probada en su completitud, ya sea
unitariamente, integración, aceptación y regresión.
- El 40% del costo de un proyecto es consumido por el testing
- Cuanto mejor podamos acelerar y completar las tareas de testeo, tendería a
minimizar el costo y los tiempos de testeo.
- Es importante tener en cuenta que decisiones arquitectónicas pueden lograr bajar
los tiempos de testeo, pero hay que tener en cuenta la complejidad y lo que impacta
esa decisión en la construcción.
Seguridad
Es el grado sobre la habilidad del sistema para resistir usos no autorizados mientras sigue
proveyendo sus servicios a los usuarios legítimos
Cumple con las siguientes características:
- NO REPUDIO: una persona no pueda negar posteriormente que realizó una acción.
el sistema debe demostrar quien realizó la acción, cuando y donde
- CONFIDENCIALIDAD: la info solo pueda ser vista por quienes están autorizados
- INTEGRIDAD: los datos no sean alterados incorrectamente.
- DISPONIBILIDAD: el sistema siga accesible para usuarios legítimos cuando lo
necesiten
- AUDITORIA: capacidad de registrar y rastrear lo que ocurrió en el sistema

Unidad 2: Diseño técnico de arquitectura
Una aplicación se compone de 3 o 4 CAPAS LÓGICAS de Arquitectura que van a estar
COMUNICADAS una con la otra para pasar información. Cada capa tiene
responsabilidades específicas. Como arquitecto hay ciertos criterios que tengo que tener en
cuenta para tomar decisiones sobre cada una de ellas.
1. Capa de presentación - Interfaz de Usuario (UI)
- Es el nexo entre los usuarios y el sistema/solución que estamos diseñando
- Siempre tiene que haber una conexión con la persona que hace uso de esa
aplicación
2. Lógica del negocio - Business Logic (BL)
- Es donde tengo el procesamiento, la transformación de los datos
- Donde armo el modelo de dominio de mi solución
- Acá modelo las entidades o los recursos necesarios
- Está muy influenciada por el negocio
3. Acceso a datos - Persistencia
- Va a tener información a largo plazo y se la va a presentar a la capa de arriba
(BL)
4. Integración
- Para cuando mi aplicación necesite información de otra aplicación (ej API)
FRONTEND - Capa de presentación
Esta capa es lo que permite al usuario INTERACTUAR con el modelo de dominio de la
aplicación (ui / gui)
Esta capa es el PUNTO DE MAYOR IMPACTO en la USABILIDAD. Debe ser fácil de
aprender, de usar, de recordar, tolerante a errores, robusto y debe ser estética
(totalmente💅)
Esta capa es compleja porque:
- Se mezcla con la lógica de negocio
- Cada usuario es diferente
- Cambian los contextos de uso
- Cuesta encontrar buenas abstracciones
- No suele ser parte del análisis
- No suele haber alguien dedicado
Existen dos ramas: UX (User eXperience) y UI (User Interface)
DECISIONES A TOMAR:
1. ¿Cómo distribuirlo?
a. Necesito distribuir la presentación solamente o también el backend.
b. Depende de si el uso es global o local → si los usuarios están en el mismo
lugar o en distintos.
2. ¿Cliente liviano o pesado?

a. Cliente liviano es el que tiene la mínima validación necesaria y delega un
montón de funcionalidades en el back end. Todas las validaciones se delegan
a la capa de lógica de negocio (es decir a la siguiente capa).
b. Un cliente pesado resuelve muchas cosas a nivel front end y solamente
envía al backend cuando es estrictamente necesario ya sea por acceso a
base de datos o por acceso a otra capa.
Ejemplo: cliente pesado es office pero las aplicaciones de google son
livianas.
3. ¿Quién controla el flujo de la aplicación?
a. Es el usuario o es la aplicación que le pide cosas al usuario.
4. ¿Cómo se estructura la navegación?
a. Pantallas y formularios
b. Ventanas o diálogos
c. Manipulación directa
5. ¿Cómo se maneja el estado conversacional?
a. Si guardamos datos del usuario cuando se loguea o no.
6. ¿Cómo se relaciona con la lógica de dominio?
7. ¿Dónde se integra la lógica?
a. Validaciones campo a campo es ir chequeando cada cosa que ingresa el
usuario. Ejemplo: ingresa fecha, chequeo fecha, ingresa mail, chequeo mail.
b. Por formulario o pantalla es chequear el formulario entero de una. Ejemplo:
cuando el usuario pone enviar yo ahí chequeo todos los campos.
c. Por caso de uso
PROBLEMAS:
1. Usabilidad Limitada
a. Drag & Drop
b. Máscaras
c. Eventos Disparados por el Server
2. Múltiples Tareas Simultáneas
3. Transacciones
a. Cómo manejar las transacciones para que sean lo más atómicas posibles.
4. Seguridad
5. Validación
6. Manejo de Errores
a. Cómo mostrarlos
b. Múltiples Errores Simultáneos
7. Unit Testing de la UI
a. Existen herramientas que simulan ser un usuario para poder testear.
8. Navegabilidad
9. Múltiples Formas de Invocar Funciones

10. User Session Management
11. Internacionalización
a. Que mi aplicación pueda cambiar de idioma.
Lenguajes y frameworks
Lenguajes COMPILADOS: se agarra todo el código y se transforma a 0 y 1 para que la
computadora lo entienda.
Lenguajes INTERPRETADOS: se lee línea por línea el código y se va entendiendo a
medida que lo lees.
Nivel
El nivel es que tan cerca estoy del sistema operativo (el sistema operativo es la capa más
baja que es la que hace la interfaz entre el usuario y los cables). Depende de qué tan cerca
del sistema operativo se ejecute mi código va a ser de BAJO o ALTO NIVEL.
Tipado
Un lenguaje es TIPADO cuando a las variables se le definen “tipos” de datos (ej: número,
letra, fecha). Le tengo que especificar que tipo de dato espero que represente. Los
lenguajes también pueden ser NO TIPADOS.
Librerías y frameworks
Existen 2 FORMAS distintas de USAR CÓDIGO que fue escrito por OTRA PERSONA. En
ambos casos existe "tu código" y existe código externo, pero la diferencia está en quién
tiene el control de la situación.
LIBRERÍA FRAMEWORK
Son paquetes de código que son de Un framework es una estructura o conjunto
alguien más y yo los puedo integrar en mi de herramientas, reglas y componentes
sistema para tener más funcionalidades. predefinidos que te ayudan a construir algo
No son obligatorias pero las uso porque me sin tener que empezar desde cero.
dan funcionalidades extra.
Te dice:
Vos decidís: - primero hacé esto,
- cuándo usarlas, - después esto otro,
- en qué orden, - ahora hace x cosa
- para qué.
Vos completás algunas partes, pero el
YO llamo a la LIBRERÍA proceso general ya está definido.
La librería está disponible para ayudarte, Mi FRAMEWORK llama a mi CÓDIGO
En lugar de ser vos quien decide
pero permanece pasiva hasta que vos
decidís usarla.
constantemente qué ejecutar, el framework
es quien dirige el proceso general.

Inversión de control
La expresión "INVERSIÓN DE CONTROL" (IoC) es un principio en el que el CONTROL de
la EJECUCIÓN deja de estar en tu código y pasa a estar en un framework o componente
externo.
Sin inversión de control: tu código decide qué se ejecuta y cuándo. yo → llamo a algo
Con inversión de control: vos escribís ciertas funciones o componentes, y otro sistema
decide cuándo ejecutarlos. algo → me llama a mi
Git
REPO REMOTO → tiene el código fuente
REPO LOCAL → está en mi compu
Yo siempre trabajo sobre el repositorio local. Cuando hago un COMMIT estoy haciendo la
actualización del código en mi repositorio local. Cuando hago PUSH estoy publicando los
cambios de mi repositorio local en el repositorio remoto. Cuando hago PULL estoy trayendo
los cambios del repositorio remoto a mi repositorio local y se combinan con mi rama local:
una RAMA LOCAL son los commits que tenemos guardados en la computadora, que luego
vamos a subir como RAMA REMOTA.
Existen múltiples ramas, tantas como queramos, pero sólo existe una RAMA PRINCIPAL,
que bien puede llamarse master o main. Sobre la master, o la main, se suelen subir las
versiones oficiales. Suele haber una RAMA DE DESARROLLO, que es la versión más
nueva de la aplicación, generalmente más inestable puesto que aún se siguen descubriendo
bugs. Sobre la rama de desarrollo, se suelen crear nuevas ramas, que son RAMAS
ATÓMICAS (muy pequeñas) que consisten en implementar nuevas funcionalidades. Apenas
esas funcionalidades estén finalizadas, se fusionan con la rama de desarrollo.
Flujo de trabajo:
1. pull
2. trabajo
3. hago commits
4. push
Si no me deja hacer el push es porque
alguien hizo un push después de mi pull,
entonces hay cambios en el repositorio
remoto que yo no tengo porque se
hicieron después de que yo trajera la
última versión de ese momento.

Gestión lógica del negocio
Es el conjunto de OPERACIONES que procesan y PRODUCEN la INFORMACIÓN que
requiere el usuario para llevar adelante el negocio.
★ Interactúa con el resto de las capas de una arquitectura, consumiendo o proveyendo
información.
★ Comúnmente es modelada por medio de abstracciones (conceptos que dominan el
problema) prescribiendo la interacción entre ellos para lograr la operación deseada.
★ Estas operaciones son representadas por decisiones lógicas, evaluaciones y
cálculos (algoritmos)
También se puede pensar la lógica de negocio como las reglas que definen cómo funciona
el negocio y qué decisiones debe tomar el sistema para cumplir esas reglas.
No tiene que ver con botones, pantallas, bases de datos o lenguajes. Tiene que ver con las
reglas de funcionamiento.
Por ejemplo, en un banco:
- una transferencia no puede realizarse si no hay saldo suficiente;
- una cuenta no puede quedar con saldo negativo;
- una transferencia mayor a cierto monto requiere validación adicional.
El lenguaje y la lógica del negocio
Los LENGUAJES IMPONEN RESTRICCIONES en cuanto a decisiones de DISEÑO en
nuestra lógica de negocios. Ciertos lenguajes ofrecen características que pueden mejorar la
expresividad. (Static vs Dynamic)
Hay lenguajes que son mejores para algunas cosas y lenguajes que son mejores para otras.
Uno elige el lenguaje para x cosa considerando:
- Readability
- Writability
- Reliability
- Productivity
Distribución del software hacia el usuario final
Cuando DISEÑAS UNA SOLUCIÓN, no solo decidís qué hace el sistema (lógica de
negocio) o en qué lenguaje lo programas, sino también CÓMO va a ser DISTRIBUÍDO Y
EJECUTADO.
→ donde va a correr mi software y cómo llegará al usuario
★ DESKTOP: el usuario instala un programa en su computadora. La lógica de negocio
puede estar dentro de esa aplicación instalada.

★ WEB: el usuario entra desde un navegador. La lógica de negocio normalmente corre
en servidores y el usuario accede por Internet.
★ MOBILE: la misma lógica de negocio podría estar disponible desde una app de
Android o iPhone.
★ EMBEBIDA: el software corre dentro de un dispositivo físico, como una impresora,
un automóvil, un router o una máquina industrial.
★ DISTRIBUIDA: distintas partes de la lógica están repartidas en varias máquinas que
colaboran entre sí. Por ejemplo, un frontend, una API y una base de datos
ejecutándose en servidores distintos.
Transaction script
TRANSACTION SCRIPT es un PATRÓN de ORGANIZACIÓN de la LÓGICA DE NEGOCIO.
Consiste en que cada caso de uso o transacción del negocio se implementa como un
procedimiento o script independiente.
EJEMPLO SISTEMA BANCARIO. Tenes estas operaciones:
- Crear cuenta
- Depositar dinero
- Transferir dinero
- Consultar saldo
Cada una de esas operaciones tendría su propio script con todos los pasos necesarios.
La característica principal de Transaction Script es que la lógica se organiza alrededor de
las acciones o transacciones del negocio, no alrededor de los objetos del dominio.
Aparecen 3 capas:
1. PRESENTACIÓN → es la que interactúa con el usuario. Puede ser una página web,
una aplicación móvil, una API, una pantalla de escritorio, etc. Su trabajo es recibir
datos y mostrarlos
2. SERVICIOS (COMANDOS) → ahí vive la lógica de negocio. Cuando alguien quiere
realizar una acción, se ejecuta un servicio específico que contiene todos los pasos
para completar esa tarea.
3. INFRAESTRUCTURA → se encarga de los detalles técnicos: bases de datos,
archivos, APIs externas, correo electrónico, colas de mensajes, etc
Domain driven design
Domain-Driven Design (DDD) es una forma de diseñar software en la que el foco principal
está en entender el negocio antes que la tecnología. Busca construir sistemas a partir de un
modelo que represente fielmente el dominio del negocio, utilizando un lenguaje común entre
expertos del negocio y desarrolladores.

Reglas de negocio
Reglas de negocio son las condiciones o restricciones que determinan qué está permitido y
qué no dentro del negocio.
Ejemplos:
- Un estudiante solo puede inscribirse si hay cupos.
- Una reserva no puede cancelarse menos de 24 horas antes.
- Un cliente no puede comprar si tiene deuda pendiente.
Workflows
Workflows son las secuencias de pasos o procesos que se siguen para completar una
operación.
Ejemplos:
Comprar un pasaje → seleccionar vuelo → ingresar datos → pagar → emitir ticket.
Hacer check-in → validar reserva → asignar asiento → generar boarding pass.
Separation of concerns (separación de responsabilidades)
La lógica de negocio no debería mezclarse con otras cosas como seguridad, logs,
persistencia, monitoreo, etc. Cuando programás una funcionalidad, deberías concentrarte
en las reglas del negocio y no mezclar todo lo demás dentro del mismo código.
CROSS-CUTTING CONCERNS: funcionalidades que atraviesan la aplicación (ej la
seguridad no afecta solo a una pantalla o a una clase; afecta a muchas partes del sistema)
→ Como esas responsabilidades aparecen en muchos lugares, si no se las separa terminan
duplicadas por todos lados.
Cuando NO hay separación de responsabilidades un método termina haciendo muchas
tareas, y si el día de mañana queres modificar la forma de hacer una de esas tareas tengo
que tocar el mismo código donde estan las reglas de negocio → sistema difícil de mantener
Tipos de separación:
1. SEPARACIÓN PROGRAMÁTICA: cada objeto tiene una responsabilidad más clara y
colaboran entre sí enviándose mensajes. Por ejemplo, una clase se ocupa de
clientes, otra de acceder a la base de datos, otra define una interfaz.
2. SEPARACIÓN DECLARATIVA: describir qué querés que ocurra sin programar todos
los detalles. Por ejemplo, cuando escribís [Required] delante de un campo, estás
declarando que es obligatorio. No escribís el código de validación; el framework lo
hace por vos.
3. SEPARACIÓN INTROSPECTIVA: Es la más avanzada. La aplicación puede
descubrir y extender funcionalidades dinámicamente utilizando mecanismos como
reflexión (reflection) o plugins. El dominio principal sigue siendo el mismo, pero
podés agregar nuevos comportamientos sin modificar el núcleo del sistema.

Persistencia de datos - BD
Las TRANSACCIONES en una base de datos deben ser ACID
- ATOMICITY (ATOMICIDAD) → una transacción se ejecuta completamente o no se
ejecuta en absoluto. No existen resultados intermedios.
Por ejemplo, si transferís $100 de una cuenta a otra:
Se descuentan $100 de la cuenta A.
Se acreditan $100 en la cuenta B.
Si el paso 2 falla, el paso 1 también debe deshacerse. No puede desaparecer el
dinero.
- CONSISTENCY (CONSISTENCIA) → La transacción debe llevar la base de datos
de un estado válido a otro estado válido, respetando todas las reglas del negocio.
Por ejemplo, si una cuenta bancaria no puede tener saldo negativo, una transacción
no debería dejarla con -$500.
- ISOLATION (AISLAMIENTO) → Si varias transacciones ocurren al mismo tiempo,
cada una debe comportarse como si fuera la única que se está ejecutando.
Por ejemplo, si dos personas compran simultáneamente el último asiento de un
avión, la base de datos debe evitar que ambas operaciones lo reserven.
- DURABILITY (DURABILIDAD) → Una vez que la transacción fue confirmada
(commit), los cambios son permanentes.
Por ejemplo, si realizás una transferencia y el banco confirma la operación, un corte
de energía cinco segundos después no debería hacer desaparecer la transferencia.
Bases de datos
- Relacionales
- NoSQL
- Grafos
- Columnares
DATA WAREHOUSE DATA LAKE
Es un repositorio de datos estructurados, Es un repositorio donde se guarda
limpios y organizados para análisis y prácticamente cualquier dato en su formato
reporting. Antes de guardar la información, original (raw data), sin necesidad de
normalmente se transforma, valida y estructurarlo previamente.
ordena. Está pensado para responder
preguntas de negocio. Todo está Puede contener CSV, JSON, PDFs,
organizado en tablas con relaciones claras. imágenes, videos, datos de sensores.
EJEMPLO: redshift EJEMPLO: S3

Consistencia es sistemas distribuidos
La consistencia en sistemas distribuidos se refiere a qué tan actualizada está la información
que recibe un usuario cuando realiza una lectura. Cuando una base de datos está replicada
en múltiples servidores, una actualización no llega instantáneamente a todas las copias.
Debido a los tiempos de red y sincronización, puede existir un período durante el cual
distintos servidores poseen versiones diferentes del mismo dato.
CONSISTENCIA EVENTUAL CONSISTENCIA FUERTE
ACEPTA esta situación. Busca EVITAR este problema.
Cuando un usuario lee información, la Cuando un usuario realiza una lectura, la
respuesta puede no reflejar una base de datos garantiza que la información
actualización realizada recientemente. Es devuelta refleje todas las operaciones de
posible recibir datos desactualizados escritura que hayan sido confirmadas
(stale data) porque la réplica consultada exitosamente → el usuario siempre ve la
todavía no ha recibido los últimos cambios. versión más reciente del dato.
Sin embargo, el sistema garantiza que, Esta garantía suele requerir una mayor
después de un tiempo, todas las copias coordinación entre los servidores, lo que
convergerán al mismo estado y las lecturas puede aumentar la latencia y reducir la
devolverán la información correcta y disponibilidad en determinadas situaciones
actualizada. de red.
- mejor escalabilidad - datos más precisos y actualizados
- mayor disponibilidad - mayor complejidad
- tiempos de respuesta más bajos - menor rendimiento
Integración de aplicaciones
La integración de aplicaciones me permite no perder el foco del core de mi negocio. El valor
agregado es lo único que me diferencia → me enfoco en eso y me integro con otras
aplicaciones para poder prestarle atención a mi diferencial.
También te permite maximizar tu propio valor, integras tus sistemas, los acoplas y haces
que sean más ágiles.
El core es donde suceden las operaciones más críticas del negocio. Es fundamental que
funcione bien porque es la base, el centro del valor agregado de tu producto. Cada industria
tiene su propio core. Una mala decisión en tu sistema core te destruye.
Estrategias de integración (las más usadas)
- USER INTERFACE: busca AUTOMATIZAR TAREAS MANUALES que implican
hacer uso de un sistema. (ejemplo: automatización de procesos que no requieren un
pensamiento lógico → ej. tocar botones y copiar y pegar textos. hay que hacer
ajustes si cambia de lugar el botón ponele). Me evita errores humanos y tener tanta
gente contratada para hacer eso.

- TRANSFERENCIA DE ARCHIVOS: (fuerte en gobiernos y bancos). Cuando hay
sistemas medio obsoletos que no prevén modernizarse. Leen archivos de texto y los
procesa. No es de uso masivo, ciertas industrias lo usan como backup de
información transmitida.
- DB (base de datos) COMPARTIDO: es una especie de evolución del intercambio de
archivos. Se pone una base de datos entre dos sistemas para que uno escriba info y
otro lo procese o modifique la info. Es bastante más utilizado entre aplicaciones o
servicios de una misma empresa. Hacerlo con empresas externas es más complejo,
se da más a nivel interempresa.
- LLAMADA REMOTA: comunicación entres servicios. Hay un intercambio con un
lenguaje común. Acuerdo en el formato del archivo.
- ORIENTADO A MENSAJES: hay tres roles: app proveedora (genera el mensaje),
app consumidora (recibe) y el canal (asegura la transmisión). El canal es
responsable de la entrega y la trazabilidad del mensaje. Ya es un sistema masivo de
integración.
Aplicaciones políglotas → tienen diferentes modelos de integración con otras aplicaciones.
API as a product
API es el medio de integración más utilizado entre aplicaciones hoy en día. No siempre es el
mejor método.
Hoy es uno de los métodos más estándares de comunicar servicios. Es simple, rápido y un
estándar. Está adoptado globalmente por la comunidad de desarrolladores y las grandes
empresas tecnológicas.
Una API es un acuerdo entre partes (de cómo se van a comunicar). Es una interfaz para
exponer un servicio al mundo. Está diseñada para ser invocada a través de la red y permitir
a los desarrolladores obtener acceso programático a los datos y la funcionalidad
dentro de una organización de una manera controlada y cómoda.
Cuando empieza la monetización de mi servicio digital empieza a verse la API como
producto, como activo. Permiten exponer capacidades de las compañías como activo a
clientes, partners y proveedores de una manera estándar, fácil de integrar y flexible. El
activo es el dato que como empresa le estoy vendiendo a terceros.
Las APIs se comunican a través de internet (ej uber y mercado pago). ¿Cuántas APIs hay
en el mundo expuestas a internet? → Aparece el concepto de API GATEWAY
API GATEWAY:
Todos los microservicios tienen que estar expuestos a quien los quiere consumir.
Para poder comunicarlos nace el API Gateway. Es un nuevo componente que permite
localizar todos los microservicios, tenerlos en un único punto de acceso. En el caso de que

algún microservicio cambie de nombre o se tenga que dividir en versiones el API Gateway
es quien los localiza y lo conecta con el usuario.
Delegamos las cuestiones de seguridad al API Gateway.
Todos los microservicios tienen que validar ciertas cuestiones de seguridad como validación
de cuenta. Para eso tiene que haber una conexión entre el API Gateway y el authorization
server. Si no delegamos esto, entonces cada microservicio va a tener que hacerse cargo de
eso.
Sus capacidades más importantes son:
- seguridad (hay empresas que fueron hackeadas y empresas que no saben que
fueron hackeadas) → necesito una capa de seguridad
- límite de rango (te empiezo a limitar para que no todo el mundo me consuma en el
mismo momento, sino no me permite escalar → ej chatgpt pro te limita los prompts)
- observabilidad
- reporte
- documentación de APIs
- Plan de monetización: método más habitual → API calls (te cobro por la cantidad
de veces que me llamas). Revenue sharing (parte de lo que cobro se lo queda la
api). No es gratis publicar y mantener una API → es costoso
- cobro
MODELOS DE PRICING: free (te doy a probar el producto para generarte un hábito /
adopción), freemium, subscription (netflix), pago por uso/transacción (allaccess), etc.
Estilos de arquitectura actuales
Antes
Las empresas estaban organizadas en distintas áreas:
- Clientes
- Core
- Finanzas
- Comercial
Cada sistema respondía a una organización.
Los sistemas empezaron a integrarse entre ellos. Esto trae mayor rapidez de respuesta y
mejores respuestas.
Ejemplo:
Das de alta a un cliente que tiene deudas porque el sistema no te decía que este cliente
tenía deudas (ya que no estaban conectados los sistemas).
En el caso de que quieras cambiar uno de los sistemas (por ejemplo el CRM) tenes que
además, cambiar todas las interfaces con los otros sistemas para que se puedan conectar
de manera correcta → esto lleva tiempo y plata

Bus de servicios
Capa intermedia donde se publicaban las apis de la empresa para interconectarse entre
plataformas de una misma empresa.
Es un sistema cuya responsabilidad es mediar entre todos los sistemas. Te permite
abstraerse de la tecnología que hay detrás y formar un ecosistema. Evita acoplar un
sistema a otro. Tiene capacidades de encolamiento (en caso de que un pedido no pueda ser
realizado al instante, el sistema guarda el pedido y lo intenta luego).
Cloud native evolution
Hubo que buscar una simplificación para generar estándar del alcance de esos servicios.
Hacían demasiadas cosas. Detrás de cada API había un servicio que tenía más
responsabilidades de las que debía tener. Se empezó a dividir los servicios en servicios más
chicos con responsabilidades más acotadas. Cambió el ciclo de vida de cómo se
desarrollan los servicios.
Microservicios
Originalmente partimos de la arquitectura monolítica donde teníamos capacidades que
resolvían las distintas capas. Solía ser una única aplicación/sistema donde estaban todas
las capacidades juntas.
Si se quería cambiar una partecita de la arquitectura había que arreglar todas las otras
capacidades ya que se modificaban también → esto llevaba tiempo y recursos innecesarios.
Ahora con la arquitectura de microservicios se agrupan las capacidades similares. Todas
las capacidades similares van a estar en una aplicación. Y vamos a tener más de una
aplicación. Las aplicaciones van a tener su ciclo de vida, contexto de ejecución y equipo de
desarrollo particulares.
Twelve factors
Son 12 principios utilizados para garantizar los microservicios
1. BASE DE CÓDIGO: Cada aplicación debe tener una única base de código
versionada, normalmente almacenada en un repositorio Git. A partir de esa misma
base de código pueden existir distintos despliegues, como desarrollo, pruebas y
producción.
2. DEPENDENCIAS: Todas las dependencias que necesita la aplicación deben
declararse explícitamente y administrarse mediante herramientas específicas. Esto
evita depender de software instalado manualmente en los servidores y garantiza que
la aplicación funcione igual en cualquier entorno.
3. CONFIGURACIÓN: La configuración debe mantenerse fuera del código fuente y
almacenarse mediante variables de entorno. De esta forma, datos como
credenciales, claves de acceso o direcciones de bases de datos pueden cambiarse
sin modificar la aplicación.

4. SERVICIOS DE APOYO: Los recursos externos, como bases de datos, sistemas de
mensajería o servicios de almacenamiento, deben tratarse como servicios
conectados a la aplicación. Esto permite reemplazarlos o modificarlos sin necesidad
de alterar el código.
5. BUILD, RELEASE, RUN: El proceso de despliegue debe dividirse en tres etapas
claramente separadas: construcción (build), liberación (release) y ejecución (run).
Esta separación facilita la automatización, reduce errores y permite identificar con
precisión qué versión está ejecutándose.
6. PROCESOS: La aplicación debe ejecutarse mediante procesos sin estado
(stateless). Esto significa que no debe almacenar información persistente en
memoria local ni en archivos temporales, sino utilizar servicios externos para
conservar los datos.
7. EXPOSICIÓN POR PUERTOS: La aplicación debe ser capaz de exponer sus
servicios directamente a través de un puerto de red. De esta manera puede
ejecutarse de forma autónoma sin depender de servidores web externos para
ofrecer sus funcionalidades.
8. CONCURRENCIA: La capacidad de procesamiento debe poder incrementarse
agregando nuevas instancias de los procesos. Esto permite escalar horizontalmente
la aplicación cuando aumenta la demanda sin necesidad de modificar su diseño.
9. DESECHABILIDAD: Los procesos deben poder iniciarse y finalizarse rápidamente.
Esto facilita el escalado automático, los despliegues continuos y la recuperación ante
fallos, ya que las instancias pueden reemplazarse con facilidad.
10. PRIORIDAD ENTRE DESARROLLO Y PRODUCCIÓN: Los entornos de desarrollo,
pruebas y producción deben ser lo más similares posible. Cuanto menores sean las
diferencias entre ellos, menor será la probabilidad de que aparezcan errores
inesperados al pasar una aplicación a producción.
11. LOGS (REGISTROS): La aplicación no debe encargarse de almacenar ni gestionar
sus propios logs. Debe generar registros como un flujo continuo de eventos,
mientras que herramientas externas se ocupan de recopilarlos, almacenarlos y
analizarlos.
12. PROCESOS ADMINISTRATIVOS: Las tareas administrativas, como migraciones de
bases de datos, cargas de información o tareas de mantenimiento, deben ejecutarse
como procesos independientes de la aplicación principal. Esto permite realizarlas de
forma controlada y repetible sin afectar el funcionamiento normal del sistema.

Architecture at Glance
Esto es una posible arquitectura de microservicios a alto nivel.
Cada microservicio tiene su interfaz donde tiene una base de datos.
Cada microservicio habla con otros microservicios siempre divididos en subdominios.
Cada microservicio va a estar expuesto a través de una API Gateway o una aplicación web
de back end que le va a permitir exponer capacidades. Cada usuario a través de una
aplicación mobile/web/de escritorio va a poder consumir a cada uno de los microservicios
pasando por un gateway.
Persistencia
Persistencia: capacidad de almacenar información de forma permanente para que siga
existiendo aunque la aplicación o el servidor se reinicien.
Por ejemplo, si un usuario realiza una compra en una página web, esa información debe
seguir existiendo aunque el servidor se apague o la aplicación se reinicie. Para lograrlo, los
datos se almacenan en medios persistentes como bases de datos, archivos o sistemas de
almacenamiento.
Capa de persistencia: componente responsable de guardar, consultar, modificar y eliminar
datos en sistemas de almacenamiento como bases de datos, archivos o servicios de
almacenamiento.
El teorema CAP
Se utiliza para analizar sistemas distribuidos y
establece que, ante una partición de red, un
sistema solo puede garantizar simultáneamente
dos de las siguientes tres propiedades:
Consistency (Consistencia): todos los nodos ven
los mismos datos al mismo tiempo.
Availability (Disponibilidad): todas las solicitudes
reciben una respuesta.

Partition Tolerance (Tolerancia a particiones): el sistema sigue funcionando aunque existan
fallos de comunicación entre nodos.
AI & MCP (Model Context Protocol)
3 tipos de IA segun capacidad:
1. ANI (artificial narrow intelligence) → se especializa en una sola tarea (ej
recomendador de netflix, LLM como chatgpt)
2. AGI (artificial general intelligence) → Capaz de aprender y razonar en múltiples
dominios, similar a un humano. Todavía en investigación.
3. SIA (superintelligent artificial intelligence) → Superaría ampliamente la inteligencia
humana. Hipotética, no existe aún.
Según funcionalidad:
- reactiva → Responde a estímulos sin memoria (ej. Deep Blue de IBM).
- con memoria limitada → Aprende de datos históricos (ej. autos autónomos).
- con teoría de la mente → Capaz de comprender emociones, intenciones (en
investigación).
- autónoma → no existe ni esta en desarrollo
Técnicas
- MACHINE LEARNING → enseñar a las maquinas con datos
- DEEP LEARNING → Subcampo del ML que usa redes neuronales profundas (con
muchas capas). Ej: visión por computadora, procesamiento de lenguaje natural.
- PROCESAMIENTO DE LENGUAJE NATURAL(NLP) → (interacción con ella)
Técnicas para entender y generar lenguaje humano.
- VISIÓN POR COMPUTADORA (CV) → Reconocimiento de imágenes, detección de
objetos, análisis de video.
- ROBÓTICA INTELIGENTE → IA aplicada a robots físicos.
- SISTEMAS EXPERTOS → Basados en reglas y lógica, más usados en los inicios de
la IA.
MCP - Model context protocol
Organiza como los modelos de IA interactúan con:
- memoria (recordar contextos previos)
- cómputo ( ejecutar calculos o procesos internos)
- prompts (Recibir y estructurar entradas para guiar la salida del modelo)
Es la CAPA DE ORQUESTACIÓN que permite a un modelo de lenguaje no solo “predecir
texto”, sino razonar, acceder a información persistente y ejecutar acciones.
Importancia:
- Mejora la coherencia y continuidad → Permite que la IA recuerde interacciones
pasadas.

- Aumenta la capacidad de razonamiento → Integra cálculos y herramientas externas.
- Hace más útil a los LLMs en la práctica → En lugar de solo responder, pueden
ejecutar workflows, conectarse a sistemas y aprender en el tiempo.
- Base de los Agentes Inteligentes → Sin MCP, los LLM serían respuestas aisladas,
sin “memoria” ni contexto preexistente.
Componentes:
1. Memoria
Almacena información a corto y largo plazo.
Ej: recordar lo dicho en sesiones previas, perfiles de usuario, contexto de proyectos.
2. Cómputo
Integración con funciones externas (APIs, bases de datos, cálculos matemáticos).
Permite a la IA ejecutar más allá del texto.
3. Prompting
Mecanismos para estructurar instrucciones.
Incluye cadenas de prompts (prompt chaining), plantillas, y contextos enriquecidos.
4. Interfaz / Protocolo
Define cómo el modelo se comunica con memoria, herramientas y usuarios.
Asegura consistencia en la interacción.
El MCP en la IA es la arquitectura que convierte a un LLM en un agente inteligente, al
darle memoria, capacidad de cómputo externo y control de prompts.
Clase invitado
Mariano Alfredo Durán, CTO de Ualá
Qué me llevo → La idea es tener un solo lugar con los datos de verdad. Podes tener cierta
replicación de los datos para algunas cosas, pero todo debería centrarse en el mismo lugar:
una fuente única de los datos.
Unidad 3: Diseño de arquitectura tecnológica
Infraestructura
La infraestructura es el conjunto de recursos físicos y lógicos que permiten que un sistema
informático funcione → es la base sobre la que se ejecutan las aplicaciones y se almacenan
los datos.
La infraestructura abarca todo lo necesario para que una aplicación pueda funcionar, desde
el edificio y la energía eléctrica hasta las redes, los servidores y el software base.

Componentes de la infraestructura
SOFTWARE BASE: Es el software que permite que el hardware funcione y que las
aplicaciones puedan ejecutarse.
HARDWARE COMPUTACIONAL: Son los recursos físicos de procesamiento y
almacenamiento.
REDES Y SEGURIDAD: Son los componentes que permiten la comunicación entre
sistemas y protegen la información.
ELECTRICIDAD Y CLIMATIZACIÓN
Toda infraestructura tecnológica necesita alimentación eléctrica estable y sistemas de
refrigeración para evitar fallos por cortes de energía o sobrecalentamiento de los equipos.
EDILICIOS: Es la infraestructura física donde se alojan los equipos. Puede tratarse de un
centro de datos (Data Center), una sala de servidores o cualquier instalación que provea
espacio físico, seguridad y condiciones adecuadas para operar los sistemas.
Hardware sizing
Entendemos por Hardware Sizing la estimación realizada con el fin de asignar equipamiento
para una aplicación.
Para ello se debe tener en cuenta lo siguiente:
★ Crecimiento a lo largo de los años el uso de la nueva aplicación.
★ Contar con información previa al análisis: tipo de aplicación, estimar cantidad:
○ usuarios,
○ concurrencia,
○ transacciones,
○ throughput, etc.
★ Realizar estimaciones tomando como parámetros y datos de entrada los datos más
reales, simular, monitorear, medir, ajustar
Más allá de definir los parámetros básicos (CPU, Memoria, Disco y redes), es importante
definir una arquitectura IT escalable, que nos permita incrementar la capacidad de cómputo
a medida que la aplicación lo requiera. La adquisición de HW escalable es una solución en
general costosa, ya que los equipos que soportan escalabilidad vertical cuestan entre un
20% y un 30% más.
Virtualización
La virtualización permite simular varios servidores lógicos en un solo hardware físico.
Permite COMPARTIR los RECURSOS del EQUIPO HOST entre todos los equipos
virtuales, como CPU, Memoria, Disco, IO.

★ Menor consumo de energía: Al contar con menos servidores físicos, el consumo de
energía disminuye
★ Menor espacio ocupado: Similar a la anterior
★ Menor costos de refrigeración: Al contar con menos servidores, la disipación
necesaria disminuye
★ Mejora los tiempos de puesta en producción de nuevos servidores: Se pueden
generar templates o plantillas con una instalación básica, lo que permite generar
rápidamente un nuevo equipo virtual.
Containers
El CONTENEDOR es una unidad de software que empaqueta una aplicación junto con todo
lo que necesita para funcionar: librerías, dependencias, configuraciones y archivos
requeridos por la aplicación. De esta manera, la aplicación se ejecutará de forma idéntica
independientemente del entorno donde se despliegue.
Por ejemplo, si se desarrolla una aplicación en Java, el contenedor puede incluir las librerías
necesarias, la Java Virtual Machine (JVM) y el código fuente o ejecutable de la aplicación.
Cuando ese contenedor se ejecuta en otro servidor o en otra computadora, la aplicación
funcionará exactamente igual porque todo lo necesario para ejecutarla ya está incluido
dentro del contenedor.
★ Rápido aprovisionamiento: De minutos a segundos
★ Cambios controlados: Dockerfile
★ Uso eficiente de recursos: Menos storage y mayor portabilidad
★ TTM: Tiempos de provisioning y stateless/inmutable infrastructure.
★ Plataformas más conocida → DOCKER
Containers surgen a partir de la virtualización.
Cuando uno tenía que desplegar aplicaciones lo hacía en servidores físicos pero con la
aparición de la virtualización, de los proveedores de cloud uno empieza a pensar en por qué
no usar un servidor físico que puede ser mío o de otra persona y ahí adentro virtualizar
servidores más chiquitos.
Ahí surge el concepto de máquina virtual (VM).
El contenedor es una VM más chiquita, disposable (inmutable).
Es una porción del sistema operativo con librerías necesarias.
Lo bueno del contenedor es que me da AISLAMIENTO del sistema operativo.
Por ejemplo, puedo estar trabajando en mi computadora que es windows, haciendo un
contenedor para mac os.
La idea de la virtualización es que sea transparente el sistema operativo host.
Es como un sistema operativo lógico que se monta sobre el sistema operativo host para
poder hacer esa traducción de librerías.

Otra ventaja es la REPETIBILIDAD, es decir yo tengo un contenedor con una aplicación en
python y no importa que sistema operativo tenga en la computadora, yo puedo armar un
contenedor y la otra persona lo va a poder ejecutar sin problema.
Es inmutable, es tan chico y tan fácil crearlo que si tiene un error no tiene sentido que me
meta a ver cual es el error sino que se tira el contenedor y se crea uno nuevo.
Kubernetes
KUBERNETES (K8s) es una plataforma de ORQUESTACIÓN de CONTENEDORES. Su
función principal es administrar automáticamente grandes cantidades de contenedores en
distintos servidores.
Cuando trabajás con Docker podés crear y ejecutar contenedores individualmente. El
problema aparece cuando tenés decenas o cientos de contenedores distribuidos en varios
servidores. Ahí es donde entra Kubernetes.
Kubernetes se encarga de desplegar contenedores, monitorearlos, reiniciarlos si fallan,
distribuirlos entre distintos servidores, escalarlos automáticamente cuando aumenta la
demanda y balancear el tráfico entre las distintas instancias de una aplicación.
La arquitectura de Kubernetes se divide en dos grandes partes:
CONTROL PLANE DATA PLANE
El Control Plane es el cerebro del clúster y El data plane es la parte que ejecuta el
se encarga de tomar decisiones y trabajo. Está compuesto por los WORKER
administrar el estado general del sistema. NODES (los servidores donde realmente se
ejecutan los contenedores)
Dentro del Control Plane:
Componentes dentro de los worker nodes
- API SERVER recibe todas las que ejecutan las aplicaciones:
solicitudes de administración del
clúster. - KUBELET es el agente que recibe
- ETCD funciona como la base de instrucciones del Control Plane y se
datos donde Kubernetes almacena asegura de que los contenedores se
toda la información de configuración ejecuten correctamente.
y estado. - KUBE-PROXY administra la
- El SCHEDULER decide en qué comunicación de red entre Pods y
nodo ejecutar cada nuevo Pod servicios.
- CONTROLLER MANAGER verifica - CONTAINER RUNTIME (Docker,
constantemente que el estado real CRI-O u otro) es el encargado de
coincida con el estado deseado crear, ejecutar y detener los
definido por el usuario. contenedores.
Pod
La UNIDAD BÁSICA DE TRABAJO en Kubernetes es el Pod. Un Pod puede contener uno o
varios contenedores que se despliegan juntos y comparten recursos. Cada Pod posee una
dirección IP propia y puede utilizar almacenamiento persistente cuando es necesario.

Deployments
Para ADMINISTRAR PODS se utilizan los Deployments. Un Deployment permite
DECLARAR EL ESTADO DESEADO DE UNA APLICACIÓN, por ejemplo cuántas réplicas
deben existir.
Kubernetes monitorea continuamente el sistema y, si alguna réplica falla o desaparece, crea
nuevas instancias automáticamente para volver al estado deseado. Esta es una de las ideas
fundamentales de Kubernetes: mantener siempre el estado deseado del sistema.
Replicasets
Los ReplicaSets son los componentes encargados de garantizar que exista siempre una
cantidad determinada de Pods idénticos ejecutándose. Los Deployments utilizan
internamente ReplicaSets para mantener la disponibilidad de las aplicaciones.
Rolling updates
Permiten actualizar una aplicación sin interrumpir el servicio. Kubernetes crea gradualmente
Pods con la nueva versión mientras mantiene funcionando los Pods de la versión anterior.
Una vez que los nuevos Pods están operativos, los antiguos se eliminan progresivamente,
evitando tiempos de inactividad.
Ingress → API Gateway
Para EXPONER APLICACIONES FUERA DEL CLUSTER se utilizan mecanismos de
entrada. Tradicionalmente se empleaba Ingress, aunque actualmente está siendo
reemplazado por Gateway API. Ambos permiten definir reglas de enrutamiento para dirigir el
tráfico externo hacia los Services y Pods correspondientes.
vendor lock in → dependencia del proveedor
Unidad 4: Adopción y proceso de entrega continua (CI/CD)
Application Lifecycle Management
La administración del ciclo de vida de la aplicación define las reglas del camino para todo el
ciclo de vida del software y los sistemas. El ALM exitoso proporciona claridad en todo el
esfuerzo de entrega, desde la definición de requisitos hasta la creación, el empaquetado y
la implementación del código.

Deployment pipelines
Es una implementación automatizada del proceso de creación, implementación, prueba y
lanzamiento de su aplicación. Cada organización tendrá diferencias en la implementación
de sus pipelines de implementación, dependiendo de su flujo de valor para la liberación de
software, pero los principios que las gobiernan no varían.
→ secuencia automatizada de tareas
Configuration management
La gestión de la configuración se refiere al proceso mediante el cual todos los artefactos
relevantes para su proyecto, y las relaciones entre ellos, se almacenan, recuperan,
identifican y modifican de forma única, segura y que permite entregar valor a través del
Deployment Pipeline.
Continuous Integration (integración continua)
La Integración Continua es una PRÁCTICA donde los desarrolladores INTEGRAN
CAMBIOS de CÓDIGO frecuentemente en un REPOSITORIO COMPARTIDO. Cada
integración dispara automáticamente una compilación y la ejecución de pruebas
automatizadas para detectar errores lo antes posible. Cuanto más rápido se detectan los
problemas, más fácil resulta corregirlos.
La integración continua suele incluir controles previos al commit, validaciones de formato,
pruebas unitarias, automatización de builds y verificaciones de calidad del código. Todo esto
se realiza automáticamente mediante servidores de integración continua.
Los principales beneficios del CI son reducir riesgos técnicos, mejorar la calidad del
software, aumentar la confianza del equipo, acelerar los tiempos de entrega y mejorar la
comunicación entre los desarrolladores
Git
Git es un sistema de control de versiones distribuido que permite registrar cambios en
archivos y coordinar el trabajo de múltiples desarrolladores sobre un mismo proyecto.
Facilita la colaboración, el seguimiento de cambios y la recuperación de versiones
anteriores del código. (YA HAY UNA SECCIÓN COMPLETA DE ESTO MÁS ARRIBA)
Continuous Delivery (entrega continua)
La Entrega Continua extiende la Integración Continua automatizando el despliegue de la
aplicación en distintos entornos de prueba. El objetivo no es necesariamente desplegar en
producción, sino demostrar que la aplicación puede ser desplegada correctamente en
cualquier momento.
Para lograrlo se utilizan estrategias de testing, métricas de calidad, análisis de código,
infraestructura como código y artefactos independientes del entorno. La aplicación va
avanzando por distintos ambientes validando su correcto funcionamiento antes de llegar a
producción.

Estrategia de testing
Durante el proceso de entrega continua se ejecutan distintos tipos de pruebas. Entre ellas
se encuentran los tests unitarios, de componentes, de integración, de contratos, de
rendimiento, de experiencia de usuario, end-to-end y de regresión. CADA NIVEL busca
VALIDAR ASPECTOS DIFERENTES de la aplicación antes de avanzar a la siguiente etapa.
Static code analysis
El análisis estático de código consiste en EXAMINAR EL CÓDIGO FUENTE SIN
EJECUTARLO para detectar posibles errores, vulnerabilidades o problemas de calidad.
Estas herramientas permiten identificar código duplicado, variables mal utilizadas, posibles
fallos de seguridad, exceso de complejidad y medir la cobertura de pruebas.
Continuous Deployment (despliegue continuo)
El Despliegue Continuo agrega un paso más al proceso anterior: una vez que todas las
validaciones son exitosas, la aplicación se despliega automáticamente en producción sin
intervención manual. Para poder implementar esta práctica es necesario contar con un
pipeline altamente automatizado y confiable.
Blue-Green deployment
El Blue-Green Deployment es una ESTRATEGIA que REDUCE RIESGOS DURANTE los
DESPLIEGUES. Consiste en mantener dos entornos idénticos de producción. Mientras uno
de ellos atiende a los usuarios, la nueva versión se despliega en el otro entorno. Una vez
validada, el tráfico se redirige hacia la nueva versión. Si ocurre algún problema, es posible
volver rápidamente al entorno anterior.
CONTINUOUS CONTINUOUS CONTINUOUS
INTEGRATION DELIVERY DEPLOYMENT
Llega hasta la construcción, Agrega el despliegue Automatiza también el
validación y generación del automático en entornos de despliegue en producción,
release de la aplicación. prueba o preproducción. sin necesidad de
intervención manual.
DevOps
DevOps es una cultura y forma de trabajo que integra desarrollo y operaciones. Busca
automatizar el ciclo completo de vida del software, desde la escritura del código hasta su
ejecución en producción, otorgando mayor autonomía a los equipos y acelerando la entrega
de valor.
Modelos operativos
El MODELO OPERATIVO define cómo trabaja una organización para construir y operar
software. Incluye gobierno, gestión de personas, procesos, herramientas y prácticas
técnicas. Dentro de este modelo aparecen disciplinas como Product Design, desarrollo de
microservicios, Continuous Testing, Continuous Delivery y Observability.

Las prácticas incluyen planificación de producto, integración continua, pruebas
automatizadas, pipelines de despliegue, monitoreo distribuido, autoescalado, manejo de
incidentes y Chaos Engineering.
Spotify model
El modelo de Spotify busca combinar dos conceptos que normalmente están en tensión:
alineación (alignment) y autonomía (autonomy). Los equipos deben tener suficiente libertad
para tomar decisiones, pero al mismo tiempo deben estar alineados con los objetivos
generales de la organización. La idea es evitar tanto el control excesivo como la falta total
de coordinación.
Para lograrlo, Spotify organiza a las personas en distintas estructuras. Los SQUADS son
equipos pequeños y autónomos responsables de una funcionalidad o producto específico.
Los TRIBES agrupan varios Squads relacionados. Los CHAPTERS reúnen personas con la
misma especialidad técnica, mientras que los GUILDS son comunidades informales donde
se comparten conocimientos e intereses comunes.
Modelo orientado a productos
Hay que DEJAR de pensar en PROYECTOS aislados para EMPEZAR a pensar en
PRODUCTOS.
PROYECTO → tiene un principio y un fin
PRODUCTO → evoluciona continuamente y requiere mantenimiento, monitoreo, mejoras y
nuevas funcionalidades a lo largo del tiempo.
En un MODELO ORIENTADO A PRODUCTOS, los equipos se organizan alrededor de
funcionalidades de negocio y no alrededor de tecnologías específicas. Cada Squad es
responsable de una parte del producto, como clientes, pedidos, stock o carrito de compras.
Estos equipos incluyen perfiles de negocio, desarrollo, testing y diseño, permitiendo
entregar valor de forma autónoma.
SRE - Site Reliability Engineering
Site Reliability Engineering (SRE) es una disciplina creada por Google que aplica principios
de ingeniería de software a las tareas tradicionales de operaciones. Su objetivo principal es
mejorar la confiabilidad de los sistemas minimizando el trabajo manual mediante
automatización.
→ SRE es lo que ocurre cuando un desarrollador diseña un equipo de operaciones.
DevOps y SRE
En algunos modelos organizativos, el equipo de desarrollo construye el software y luego lo
transfiere al equipo SRE. Antes de aceptar esa responsabilidad, el equipo SRE puede exigir
evidencia de calidad, métricas, logs y pruebas que demuestren que el sistema está listo
para operar en producción. Incluso puede rechazar la entrega si considera que no cumple
los estándares necesarios.

Objetivos del SRE
El equipo SRE busca garantizar:
★ Alto rendimiento.
★ Alta disponibilidad (uptime).
★ Bajo costo operativo.
★ Facilidad de despliegue.
★ Escalabilidad.
★ Observabilidad.
★ Automatización.
Para lograrlo suele ofrecer servicios compartidos como monitoreo, logging, métricas,
autoescalado, infraestructura self-service y frameworks de automatización.
Principios del SRE
★ Automatizar todo lo posible.
★ Involucrar a operaciones desde la etapa de diseño.
★ Documentar las decisiones.
★ Versionar todo.
★ Medir antes de modificar cualquier cosa.
También aparecen conceptos muy asociados a SRE como:
★ Eliminar tareas repetitivas (toil).
★ Conocer los niveles de servicio.
★ Aceptar cierto nivel de riesgo.
★ Entender qué está roto y por qué.
★ Mantener los sistemas simples.
★ Automatizar casi todo.
★ Realizar despliegues confiables.
★ Aplicar Chaos Engineering.
