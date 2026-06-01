Parcial 2025 - 2do cuatrimestre
Escenario:
AutoSeguro, una startup que está transformando el sector de seguros para automotores en
Latinoamérica, experimenta un crecimiento exponencial. Su plataforma móvil permite a los
usuarios cotizar y solicitar una póliza de seguro en minutos, enviando datos y fotos del
vehículo directamente desde la app para una inspección virtual. El éxito de la plataforma se
ha acelerado tras una nueva regulación que facilita la contratación de seguros digitales,
consolidándose como la opción preferida para la adquisición de nuevas pólizas.
La empresa ha expandido sus servicios incorporando un sistema de alertas de vencimiento
de pólizas, un marketplace de talleres y repuestos, y recientemente ha implementado un
sistema de IA para la evaluación inicial de daños en siniestros a partir de fotografías.
Además, está integrando un servicio externo de "DriverScore" que permite a los usuarios
con buenos hábitos de manejo acumular puntos para obtener descuentos en la renovación
de su póliza y en servicios asociados.
Sin embargo, el crecimiento acelerado está poniendo en evidencia las limitaciones de su
arquitectura actual. La plataforma, que comenzó como una solución monolítica, está
mostrando signos de sobrecarga: durante los fines de semana y fines de mes, el tiempo de
respuesta promedio para cotizar una póliza supera los 5 segundos —un 80% por encima del
umbral aceptable—, y se registran caídas parciales del servicio de carga de siniestros en
más del 20% de las jornadas con alta demanda. Estas situaciones se agravan durante
eventos climáticos severos (como granizadas), donde el número de siniestros simultáneos
puede incrementarse hasta un 300% respecto al promedio diario. Este estrés revela cuellos
de botella estructurales que impactan directamente en la experiencia del cliente y la
eficiencia operativa de los liquidadores de siniestros.
La empresa necesita una arquitectura que pueda manejar datos personales y de vehículos
de manera segura, garantizar alta disponibilidad para la gestión de siniestros, y mantener
tiempos de respuesta óptimos incluso en momentos de máxima demanda. Además, debe
poder integrar fácilmente nuevas tecnologías y servicios, como dispositivos IoT para
telemática y nuevas herramientas de análisis de riesgo basadas en IA.

PARTE 1:

1.  Crea un diagrama de contexto que represente el servicio de AutoSeguro.
2.  Define 3 drivers fundamentales y 3 atributos de calidad para la nueva arquitectura

tecnológica de la plataforma. Justifica por qué cada uno de los drivers y atributos de
calidad según el escenario propuesto. Identificar también qué restricciones se
pueden identificar (Tener en cuenta que al tratarse de datos personales, financieros
y de vehículos, hay regulaciones específicas que cumplir).

3.  Varios competidores están optando por arquitecturas basadas en microservicios

para sus plataformas de seguros. ¿Considerarías esta aproximación para
AutoSeguro o preferirías mantener y escalar la arquitectura monolítica actual que ha
demostrado ser confiable durante los últimos 3 años? Enumera y explica al menos 2
ventajas y 2 desventajas del enfoque que propondrías, describiendo cómo mitigarías
estas desventajas.

4.  ¿Cómo implementarías CI/CD en un entorno donde los errores pueden tener

consecuencias críticas para los clientes (ej. un problema en la denuncia de un
siniestro)? Justificar en menos de 10 renglones.

PARTE 2:

1.  El equipo directivo está considerando expandir los servicios para incluir integración
con dispositivos telemáticos IoT (instalados en los vehículos) para monitoreo de
hábitos de manejo en tiempo real (kilómetros recorridos, aceleraciones, frenadas,
etc.). Realiza los cambios necesarios en la arquitectura para soportar esta nueva
funcionalidad en el MVP, actualizando los drivers, el diagrama de contexto y las
decisiones arquitectónicas previas. Explica en menos de 10 renglones y
complementa con un diagrama de arquitectura en capas.

2.  Considerando la criticidad del servicio, se plantea la incorporación de un equipo
SRE. Explica brevemente (máximo 10 renglones) qué prácticas de SRE serían
especialmente relevantes para mantener la confiabilidad del servicio en un contexto
de seguros.

3.  Analiza 2 riesgos críticos asociados a los drivers propuestos en la Parte 1
(considerando especialmente la sensibilidad de los datos personales y la
disponibilidad del servicio de siniestros) y proponga medidas de mitigación para
cada uno. Explica cómo estas medidas asegurarían la continuidad y seguridad del
servicio.

RESPUESTAS ESPERADAS

A continuación, se presentan las respuestas esperadas para cada parte del examen:

PARTE 1 - RESPUESTAS:

1) Diagrama de Contexto:

[El diagrama debería mostrar]:

●  Sistema central: Plataforma AutoSeguro
●  Sistemas externos minimos:
○  Sistema "DriverScore"
○  Alertas vencimientos
○  Sistemas de talleres y proveedores de repuestos
○  Servicio IA evaluacion daños

opcionales:

○  Gateway de Pagos
○  Bases de datos de registros vehiculares gubernamentales
○  Sistema de mensajería/notificaciones (SMS, Push, Email)

●  Actores:

○  Clientes / Usuarios de la app
○  Agentes de seguros / Productores
○  Liquidadores de siniestros
○  Administradores del sistema

2) Drivers fundamentales:

Drivers:

- Nueva regulación para facilitar contratación

- Limitaciones capacidad

- Innovación (IA - IOT)

Attr calidad:

●  a) Seguridad y Cumplimiento Normativo:

○  Justificación: La plataforma maneja una gran cantidad de Información

Personalmente Identificable (PII), datos financieros sensibles (tarjetas de
crédito) y datos de vehículos. Es fundamental cumplir con regulaciones de
protección de datos como GDPR o leyes locales, así como normativas

específicas de la industria de seguros. La protección de estos datos es crítica
para mantener la confianza del cliente y evitar sanciones legales.

●  b) Alta Disponibilidad y Confiabilidad:

○  Justificación: El servicio de declaración de siniestros es crítico y debe estar
disponible 24/7. Un cliente que acaba de sufrir un accidente necesita poder
reportarlo de inmediato. Una caída del sistema en ese momento generaría
una experiencia de cliente extremadamente negativa y podría tener
implicaciones operativas graves.

●  c) Escalabilidad y Elasticidad:

○  Justificación: La demanda del servicio es variable. Puede haber picos

durante campañas de marketing o, de forma impredecible, durante eventos
masivos como tormentas de granizo que generan miles de siniestros en
pocas horas. La arquitectura debe poder escalar rápidamente para manejar
estos picos de carga sin degradar el rendimiento.

●  Restricciones identificables:

○  Regulaciones de la superintendencia de seguros local e internacional.
○  Requisitos de almacenamiento de datos en servidores locales (soberanía de

datos).

○  Cumplimiento de estándares de seguridad para pagos (PCI DSS).
○  Necesidad de mantener registros de auditoría completos para todas las

transacciones y comunicaciones.

3) Recomendación arquitectónica:

Se recomienda una migración gradual a una arquitectura de microservicios.

●  Ventajas:

1.  Escalabilidad independiente: Permite escalar únicamente los componentes
que reciben alta demanda (ej. el servicio de siniestros durante una tormenta)
sin necesidad de escalar toda la aplicación, optimizando costos y recursos.
2.  Aislamiento de fallos (Resiliencia): Un fallo en un servicio no crítico, como
el marketplace de talleres, no afectaría la capacidad de un cliente para
cotizar una póliza o declarar un siniestro, mejorando la disponibilidad general
del sistema.

●  Desventajas:

1.  Complejidad en la gestión de datos distribuidos: Mantener la consistencia
de los datos entre diferentes servicios (ej. pólizas y clientes) es un desafío
complejo.

2.  Mayor sobrecarga operativa (Overhead): Requiere una infraestructura más

compleja para el despliegue, monitoreo y comunicación entre servicios.

●  Mitigación:

1.  Para la gestión de datos, se pueden utilizar patrones como SAGA para

manejar transacciones distribuidas. Implementar una estrategia de "datos por
servicio" clara desde el inicio.

2.  Para el overhead operativo, se debe invertir en una plataforma robusta de
orquestación de contenedores (como Kubernetes) y en herramientas de
observabilidad (monitoreo, logging, tracing) para gestionar la complejidad.

4) Implementación de CI/CD:

La implementación de CI/CD es altamente recomendada, pero con salvaguardas estrictas.
El pipeline debe incluir múltiples entornos de prueba (desarrollo, QA, pre-producción) que
repliquen el ambiente productivo. Se debe poner un fuerte énfasis en el testing
automatizado exhaustivo, incluyendo pruebas unitarias, de integración, de contrato, de
seguridad (SAST/DAST) y de carga. Los despliegues a producción deben ser graduales
usando técnicas como Canary Releases o Blue/Green deployments, liberando el
cambio a un pequeño porcentaje de usuarios antes de un despliegue total. Es fundamental
tener la capacidad de realizar un rollback automático e inmediato si el monitoreo
detecta un aumento en la tasa de errores.

PARTE 2 - RESPUESTAS:

1) Integración de dispositivos IoT (Telemática):

●  Cambios en la arquitectura:

1.  Nuevo driver: Interoperabilidad y Procesamiento de Datos en Tiempo Real.
2.  Actualización del diagrama de contexto: Agregar un "Gateway de

Dispositivos IoT" y un "Servicio de Procesamiento de Datos Telemáticos".

3.  Decisión arquitectónica: Implementar una nueva capa de integración

específica para IoT en la arquitectura.

●  Diagrama de arquitectura en capas:

1.  Capa de Presentación (Apps móviles, Portal Web)
2.  Capa de API Gateway
3.  Capa de Microservicios (Cotizaciones, Pólizas, Siniestros, IA, etc.)
4.  Capa de Integración IoT (Nueva capa para ingesta, procesamiento y

análisis de datos telemáticos)

5.  Capa de Datos y Persistencia (Bases de datos SQL y NoSQL para

diferentes necesidades)

6.  Capa de Seguridad (Transversal a todas las capas)

●  Explicación: La nueva capa de Integración IoT será responsable de la ingesta de un
alto volumen de datos de los dispositivos telemáticos. Procesará esta información en
tiempo real para detectar patrones de manejo y alimentar el servicio "DriverScore".
La arquitectura de microservicios facilita la adición y escalabilidad independiente de
este nuevo componente, que tendrá requisitos de rendimiento y almacenamiento
muy diferentes a los servicios transaccionales existentes.

2) Prácticas SRE relevantes:

Para un servicio de seguros, las prácticas SRE más relevantes serían:

●  Definición de SLOs (Service Level Objectives) y Error Budgets: Establecer

objetivos claros de disponibilidad y latencia para los flujos críticos (ej. "el 99.95% de
las solicitudes de denuncia de siniestros deben completarse en menos de 3
segundos"). El presupuesto de error permitiría balancear la innovación con la
fiabilidad.

●  Automatización de operaciones (Toil Reduction): Automatizar tareas manuales y
repetitivas, como el aprovisionamiento de infraestructura o la gestión de alertas, para
reducir el riesgo de error humano.

●  Planificación de capacidad y pruebas de carga: Simular eventos de alta demanda
(como una granizada) para asegurar que el sistema pueda escalar y manejar la
carga, evitando caídas durante crisis reales.

●  Postmortems sin culpa (Blameless Postmortems): Cuando ocurra un incidente,

realizar un análisis enfocado en identificar las causas raíz en los sistemas y
procesos, no en culpar a las personas, para aprender y prevenir futuras fallas.

3) Riesgos críticos y mitigación:

●  Riesgo 1: Brecha de seguridad y filtración de datos sensibles de clientes y

vehículos.

○  Mitigación:

1.  Cifrado de datos de extremo a extremo: Cifrar toda la información
sensible tanto en tránsito (TLS) como en reposo (en las bases de
datos).

2.  Control de Acceso Basado en Roles (RBAC) estricto: Asegurar

que los empleados solo puedan acceder a la información
estrictamente necesaria para su función.

3.  Auditorías de seguridad periódicas: Realizar pentesting y

auditorías de seguridad por parte de terceros de forma regular para
identificar y corregir vulnerabilidades.

4.  Monitoreo continuo de seguridad: Utilizar herramientas para

detectar y alertar sobre actividades sospechosas o intentos de acceso
no autorizado en tiempo real.

●  Riesgo 2: Caída del sistema de declaración de siniestros durante un evento de

alta demanda.

○  Mitigación:

1.  Arquitectura Multi-Región/Multi-AZ: Desplegar la infraestructura en
múltiples zonas de disponibilidad o regiones geográficas para que, si
una falla, el tráfico pueda ser redirigido automáticamente.

2.  Sistemas de Failover automático: Implementar balanceadores de

carga y bases de datos con replicación que permitan una
conmutación por error automática y sin intervención manual.

3.  Implementación de patrones de resiliencia: Usar patrones como
Circuit Breakers (para evitar que un servicio fallido afecte a otros) y
Bulkheads (para aislar recursos por servicio).

4.  Plan de Recuperación ante Desastres (DRP) probado: Tener un
plan detallado y realizar simulacros periódicos para asegurar que el
equipo y los sistemas puedan recuperarse de un fallo mayor en un
tiempo aceptable.

Criterios corrección

Escala por punto (0–3):
 3 Logrado · 2 Parcial · 1 Inicial · 0 Sin evidencia

Ponderación de cada parte:

●  Parte 1 (libro abierto + internet, tiempo limitado): pondera 40% del total.
●  Parte 2 (sin material de ayuda): pondera 60% del total.

% total = ( suma_pts1/12 * 0,4 + suma_pts * 0,6 ) * 100

Se aprueba con 4 (60%) NOTA:

% total

nota correspondiente

< 60%

60-65%

66-80%

81-90%

2

4

6

8

>90%

9 (sumar punto conceptual si corresponde)

Parte 1 (4 puntos)

P1.1 – Crea un diagrama de contexto que represente el servicio de AutoSeguro.

●  Qué buscar: límites del sistema, actores externos (usuarios, partners, reguladores),

flujos de información principales.

●  3: Diagrama claro y legible; actores y flujos (principales) completos; límites bien

definidos.

●  2: Diagrama correcto con omisiones menores o rotulado parcial.

●  1: Diagrama confuso/incompleto; actores o límites poco claros.

●  0: No presenta o es ilegible.

P1.2 – Define 3 drivers fundamentales y 3 atributos de calidad (con breve
justificación).

●  Qué buscar: drivers de negocio priorizados; atributos medibles (p.ej., satisfacción,
tiempo, costo, confiabilidad); relación con el caso (datos sensibles/vehiculares,
regulación).

●  3: Drivers y atributos pertinentes, medibles y trazados al caso; breve justificación y

estructurado usando escenarios.

●  2: Pertinentes pero con métricas vagas o justificación superficial.

●  1: Genéricos; sin métricas o sin relación clara con el caso.

●  0: Ausentes.

P1.3 – Arquitecturas basadas en microservicios vs. alternativas: desventajas y
mitigaciones.

●  Qué buscar: identifica al menos 2 desventajas (complejidad operativa, latencia

entre servicios, datos distribuidos, costo) y cómo mitigarlas (APIs bien definidas,
observabilidad, SAGA/outbox, automatización).

●  3: Expone desventajas concretas y mitigaciones accionables; reconoce trade‑offs.

●  2: Enumera desventajas válidas con mitigaciones genéricas.

●  1: Lista desventajas sin mitigación o con confusiones.

●  0: No responde.

P1.4 – CI/CD en contexto con alto costo de error (seguros).

●  Qué buscar: pipeline simple con pruebas clave (unitarias/integración/contrato),

validaciones previas, despliegue gradual (canary/blue‑green) y rollback.

●  3: Propone pipeline conciso y seguro (pruebas mínimas + despliegue gradual +

rollback), justificando en lenguaje simple.

●  2: Pipeline razonable con alguna pieza faltante (p.ej., sin rollback o sin pruebas de

contrato).

●  1: Ideas vagas (solo “testear y desplegar”); sin medidas de control.

●  0: No responde.

Parte 2 (3 puntos)

P2.1 – Expansión de servicios y arquitectura en capas (incluye diagrama simple).

●  Qué buscar: descripción breve de nuevos servicios/capacidades y diagrama en

capas (presentación, negocio, datos/integraciones).

●  3: Explica expansión de forma coherente con la Parte 1 y aporta diagrama en capas

legible.

●  2: Idea válida con diagrama básico o faltan capas/responsables.

●  1: Descripción difusa; diagrama confuso o ausente.

●  0: No responde.

P2.2 – Confiabilidad/continuidad del servicio (alta criticidad).

●  Qué buscar: medidas simples de disponibilidad y resiliencia (redundancia básica,

monitoreo, alertas por síntoma, plan ante caídas).

●  3: Presenta 2–3 medidas concretas y viables (p.ej., réplica activa, alertas por tasa de

errores, página de estado).

●  2: Menciona disponibilidad o continuidad, no ambos; acciones generales.

●  1: Ideas muy vagas; sin acciones.

●  0: No responde.

P2.3 – Dos riesgos críticos y su tratamiento.

●  Qué buscar: 2 riesgos coherentes con los drivers/partes previas (p.ej., baja

adopción, fuga de datos) y acción específica (piloto, NPS, cifrado, controles de
acceso, auditoría).

●  3: Riesgos bien elegidos + acciones concretas de mitigación/validación.

●  2: Riesgos válidos con acciones genéricas.

●  1: Riesgos genéricos sin acciones.

●  0: No responde.

Coherencia transversal (control)

●  Aplique un ajuste de −10 a +10 sobre la nota final si detecta contradicciones o, por

el contrario, una excelente trazabilidad entre objetivos ↔ propuesta ↔
drivers/atributos ↔ decisiones ↔ métricas.

●  Ejemplos de incoherencia: drivers de confiabilidad sin medidas de continuidad

(P2.2); atributos de tiempo de respuesta sin observabilidad/medición (P1.4 / P2.1);
expansión que contradice el alcance del contexto (P1.1).

Cálculo rápido

●  Nivel por punto (0–3) → sumar 7 niveles → Nota (%) = (suma / 21) × 10.

●  Aplicar Coherencia transversal al final si corresponde (−1 a +1).

Checklist para docentes

●  P1.1 Diagrama de contexto claro

●  P1.2 Drivers + atributos medibles

●  P1.3 Desventajas MS + mitigaciones

●  P1.4 CI/CD seguro (gradual + rollback)

●  P2.1 Expansión + diagrama en capas

●  P2.2 Confiabilidad/continuidad (medidas concretas)

●  P2.3 Dos riesgos + acciones

●  Coherencia transversal verificada


