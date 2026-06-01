Arquitectura de la
Tecnología Informática
Gustavo Brey
Federico Catinello
Gaston Escobar

¿Qué es Presentación?

Es lo que permite al

usuario interactuar con

el modelo de dominio de

la aplicación (ui / gui)

Usabilidad

La presentación es el punto de mayor impacto en la usabilidad.

▪ Fácil de aprender
▪ Fácil de usar
▪ Fácil de recordar
▪ Tolerante a errores
▪ Robusto
▪ Buena impresión (?)

¿Por qué es tan complejo?

▪ Se mezcla con la lógica de negocio
▪ Cada usuario es diferente
▪ Cambian los contextos de uso
▪ Cuesta encontrar buenas abstracciones
▪ No suele ser parte del análisis
▪ No suele haber alguien dedicado

https://userinyerface.com/

Se mezcla con la lógica

“...Y cuando elijo el país, dependiendo si es Argentina

u otro, debe validar si el CPA es correcto.”

Usuarios diferentes

▪ Etnografía
▪ Customización
▪ Accesibilidad

Contexto de Uso

Decisiones a Tomar

▪ ¿Cómo distribuirlo?
▪ ¿Cliente liviano o pesado?
▪ ¿Quién controla el ﬂujo de la aplicación?
▪ ¿Cómo se estructura la navegación?
▪ ¿Cómo se maneja el estado conversacional?
▪ ¿Cómo se relaciona con la lógica de dominio?
▪ ¿Dónde se integra la lógica?

1- Distribución

La presentación puede ser condicionada por el despliegue

▪ Muchos clientes = muchas máquinas
▪ Los usuarios están en distintos lugares
▪ Puedo separar la presentación para solucionarlo ¿O no?

2- Cliente pesado y liviano

La decisión impacta básicamente en

▪ Despliegue
▪ Cercanía con el dominio
▪ Ubicación de la lógica de negocio

3- Control de la Iniciativa

▪ User Initiative

  Pedido-Respuesta
  Orientado a Eventos

▪ Application Initiative

  Usuario contesta preguntas
  Wizard
  Alarmas y eventos disparados por la aplicación

▪ Combinada

Interactivo, Conversación

  Continuation

4- Formas de Navegación

▪ Pantallas y Formularios

  Stateless
  Terminal boba / Mainframe, Web Tradicional

▪ Ventanas o Diálogos

  Stateful / Wizards
  Cliente – Servidor, RIA

▪ Manipulación Directa

  Objetos

5- Estado conversacional (sesión)

▪ Cliente
▪ En cada pedido
▪ Servidor (Session)
▪ Compartido
▪ Caso de Uso (Flow)

6- Integración con el dominio de la aplicación

▪ Cliente
▪ En cada pedido
▪ Servidor (Session)
▪ Compartido
▪ Caso de Uso (Flow)

7- ¿Dónde se integra la lógica?

▪ Campo a campo
  Validaciones
  Máscaras
  Pickers y otros controles más elaborados

▪ Por formulario o pantalla
  Lo más utilizado
  Más cerca de la tecnología, a veces menos conceptual

▪ Por caso de uso

  Ejecución de un caso de uso de negocio

Un poco de historia

▪ Botones y luces
▪ Impresoras
▪ Línea de comando
▪ Terminales
▪ Cliente Servidor
▪ Engines Gráﬁcos
▪ Web
▪ RIA
▪ SPA

Clientes pesados tradicionales

▪ AWT, Swing, SWT – Java
▪ .Net Desktop - VB6
▪ Delphi
▪ Dolphin – Smalltalk

Web tradicionales

▪ PHP
▪ JSP / Servlets
▪ ASP
▪ Cold Fusion
▪ Perl
▪ Algunas herramientas
  Struts – Stripes
  Taglibs
  XSL

Web + Components

▪ Tapestry
▪ JSF
▪ ASP .Net
▪ Web Objects

Herramientas RIA

▪ Javascript + DHTML
▪ Applets
▪ ActiveX
▪ AJAX y Web Sockets
▪ Flash
▪ SVG (gráﬁco de vectores escalares) y Canvas

Plataformas RIA

▪ XUL (XML + Javascript + Stylesheets)
▪ Flex (Apache ex macromedia, MXML), Lazslo, Air
▪ GWT <- DEAD
▪ HTML5
▪ Java FX, Silverlight (.NET) <- DEAD

SPA

▪ Angular.io
▪ React.js
▪ Vue.js
▪ Ember.js

Otros Problemas (I)

▪ Usabilidad limitada
  Drag & Drop
  Máscaras
  Eventos disparados por el server

▪ Múltiples tareas simultáneas
▪ Transacciones

Otros Problemas (II)

▪ Seguridad
▪ Validación
▪ Manejo de errores

  Cómo mostrarlos
  Múltiples errores simultáneos

▪ Unit Testing de la UI

Otros Problemas (III)

▪ Navegabilidad
▪ Múltiples formas de invocar funciones
▪ User Session Management
▪ Internacionalización

Práctica - MiDelivery Pedidos

▪ Lenguaje:
Javascript
▪ Framework:
Vue JS

Código: https://github.com/ITBA-AdelaTI/midelivery-frontend

Muchas gracias


