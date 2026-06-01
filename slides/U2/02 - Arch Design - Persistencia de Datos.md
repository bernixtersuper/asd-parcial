Arquitectura de la
Tecnología Informática
Gustavo Brey
Federico Catinello
Gaston Escobar

Persistencia de Datos

...a 10 mil pies

Agenda

- Tipos de bases de datos

Relacionales

-
- NoSQL
- Grafos
- Columnares
- Tipos de storage

In-Memory

-
- Disco (no hay slides, es el storage regular)

- Warehouses vs Lakes
- Distribución y consistencia

Relacionales

Documental

Documentales

Grafos

Columnar

Clave-valor

Warehouses vs Lakes

Distribución vs Consistencia

-

Eventually Consistent Reads

When you read data from a table, the response might not reﬂect the results of a recently completed write operation. The

response might include some stale data. If you repeat your read request after a short time, the response should return the

latest data.

-

Strongly Consistent Reads

When you request a strongly consistent read, thd database returns a response with the most up-to-date data, reﬂecting

the updates from all prior write operations that were successful. A strongly consistent read might not be available if there

is a network delay or outage.

Distribución vs consistencia (cont)


