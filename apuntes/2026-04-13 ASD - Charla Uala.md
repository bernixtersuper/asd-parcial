# Requerimiento vs. Requisito
- Requerimiento: Es un deseable
- Requisito: Es una condicion necesaria y suficiente. 
# Charla de Mariano Duran 
Mariano Duran: Profesor del curso, CTO de Uala. 
## Como comienza una entidad financiera
1. Una idea
2. Plan de negocio
3. Capital
4. Presentar un expediente ante un ente regulador (BCRA)
	1. Toma su tiempo, es un proceso
5. Una vez que se aprueba se recibe un alivenvia bancaria para comenzar a trabajar en el sistema
6. Una vez que recibis la bancaria tenes un anio hasta implementar la app
## Decisiones a tomar
- Datacenter
	- En su momento no se podia 
- In house / Cloud
- Saas vs. Infraestructura
	- Es decir. Lo desarrollo en mi infraestructura o es una aplicacion de 3eros
- Red procesamietno
- Tarjeta/marca
- Productos/servicios
- Lo desarrollo para web o para android/ios
	- Si tengo una **estructura hibrida** puedo lanzar un unico codigo fuente y que funcione en todos los dispositivos
	- Por otro lado, si elijo el **desarrollo nativo** tengo que programar en distintos lenguajes
- Definir el proceso de onboarding
	- El proceso por el que un usuario se puede convertir en un cliente
	- Proceso
		- Verificacion de la identidad
		- Probar que es quien dice ser
			- RENAPER
		- Productos
		- Gestion Identidad

## Redes
Integraciones con los que decide trabajar UALA
### COELSA
- Alias
- Transferencias
- Debin
- Pagos QR
### Prisma/Link
- CBUk
- Transferencias / T Pull
- Pagos QR
- Procesamiento Tarjeta de debito (TD) / TP / Tarjeta de credito (TdC)
### Fiserv / Prisma
- Procesamiento de TdC
### BCRA
## Aplicativos
- Anti-Money-Laundering
	- *Complif* es uno
- RRII
- Gestion de cobranza
- CRM
- Mas grande: Core bancario
	- Aca tenes todas las operaciones transaccionales de tu negocio
	- Muchas veces **Legacy**
	- Esta probado y muy auditado
## Single source of truth
Donde viven los datos con mayor fidelidad. 
## Motor de regla de negocios
Concatenar eventos (ifs) para encontrar casos de posible lavado de dinero, etc. Aca aparece el CEP (Complex event Processing). 
## Proceso
Para una tarjeta de debito la consulta de si se puede hacer una compra se va a chequear si tiene saldo en el **core del negocio**. Si se trata de una tarjeta de credito, se chequea con prisma que no se pase de su limite
## Open Banking
Las fintech obligaron a los bancos a API-ficarse y se les esta exigiendo que se adhieran al standard de *Open Banking* para ser mas transparentes. En chile esto se exige por ley. 