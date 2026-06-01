Arquitectura de la
Tecnología Informática
Gustavo Brey
Federico Catinello
Gaston Escobar

GESTION LOGICA DE NEGOCIO
Es el conjunto de operaciones que procesan y producen la información que
requiere el usuario para llevar adelante el negocio.
● Interactúa con el resto de las capas de una arquitectura, consumiendo o proveyendo
información.
● Comúnmente es modelada por medio de abstracciones (conceptos que dominan el
problema) prescribiendo la interacción entre ellos para lograr la operación deseada.
● Estas operaciones son representadas por decisiones lógicas, evaluaciones y cálculos
(algoritmos)

ENAMORATE DEL PROBLEMA,
NO DE LA SOLUCIÓN

Los lenguajes “imponen” restricciones en cuanto a decisiones de diseño en
nuestra lógica de negocios. Ciertos lenguajes ofrecen características que
pueden mejorar la expresividad. (Static vs Dynamic)
ERAWTFOS
ED
ARUTCETIUQRA
ED
OCITCÁRP
OSRUC
RELACIÓN CON EL LENGUAJE
● Ruby/Python: Modules, blocks, Mixin, Metaprogramming, Duck typing, etc.
Vs
Java: Clases abstractas, Interfaces, Generics, Enum
● Consideraciones de los lenguajes, tales como Readability, Writability, Reliability y
Productivity.

WAT

MODO DE DISTRIBUCIÓN
| Desktop      | Web    | Embebidas |
| ------------ | ------ | --------- |
| Distribuidas | Mobile |           |

TRANSACTION SCRIPT
Presentación
Servicios (Comandos)
Infraestructura

DOMAIN DRIVEN DESIGN

WORKFLOWS Y REGLAS

SEPARATION OF CONCERNS
Testing
Tracing
Security
Monitoring Persistence
Lógica de
negocio
Circuit Breaker
Logging
Authentication A/B Testing
Fault Injection

SEPARATION OF CONCERNS
● Concerns: Es una pieza de software (componente, clase, etc) que debe ser implementada
en el sistema.
● Cross-cutting concern: Funcionalidad que afecta a toda nuestra arquitectura. No se trata
de una responsabilidad específica de un componente. Debe ejecutarse para todo un
conjunto de componentes.

SEPARACIÓN - NO SEPARACIÓN
Todo mezclado en el mismo código
Extremadamente difícil de mantener
Guardar()
{
// Manejo el evento de guardar
// Abro una transacción
// Verifico reglas de negocio
// Logueo la transacción
// Guardo
// Cierro la transacción
}

SEPARACIÓN - PROGRAMÁTICA
Separación de responsabilidades mediante objetos que se
mandan mensajes entre sí

SEPARACIÓN - DECLARATIVA
Separa la lógica de negocio de aspectos intrusivos.
Parametriza fuera del código los componentes arquitecturales.
Me concentro en el qué y no en el cómo.
[Required]
<Button Width="102" public void Email(string email)
Height="31" {
Click=“OnClick” /> this.Email = email;
}

SEPARACIÓN - INTROSPECTIVA
Puedo manipular la lógica utilizando Reflection
Modifica el comportamiento de mi aplicación
Me permite extender mi aplicación
Plugin
Plugin Plugin
Dominio

Práctica - API ReST
▪ Lenguaje:
Python
▪ Framework:
Flask
Código: https://github.com/ITBA-AdelaTI/products-backend

Muchas gracias
