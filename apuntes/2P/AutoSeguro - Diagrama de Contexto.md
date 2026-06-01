# AutoSeguro - Diagrama de Contexto

> Parcial 2025 2do cuatrimestre - Parte 1, Pregunta 1

```mermaid
graph TD
    %% Actores
    Cliente(["👤 Cliente / Usuario\nde la app"])
    Agente(["👤 Agente de Seguros\n/ Productor"])
    Liquidador(["👤 Liquidador\nde Siniestros"])
    Admin(["👤 Administrador\ndel Sistema"])

    %% Sistema central
    AS["🏢 PLATAFORMA\nAUTOSEGURO"]

    %% Sistemas externos - mencionados en el enunciado
    DS["⭐ DriverScore\n(puntaje de manejo)"]
    IA["🤖 Servicio IA\nEvaluación de Daños"]
    Talleres["🔧 Marketplace\nTalleres y Repuestos"]
    Alertas["🔔 Servicio de Alertas\nVencimiento de Pólizas"]

    %% Sistemas externos - opcionales razonables
    Pagos["💳 Gateway\nde Pagos"]
    Notif["📱 Sistema de\nNotificaciones\n(SMS / Push / Email)"]
    Registros["🏛️ Registros Vehiculares\nGubernamentales"]

    %% Flujos - Actores → Sistema
    Cliente -- "Cotizar póliza\nCargar siniestro\nSubir fotos" --> AS
    Agente -- "Gestionar pólizas\nConsultar cartera" --> AS
    Liquidador -- "Evaluar siniestros\nAutorizar pagos" --> AS
    Admin -- "Configurar sistema\nGestionar usuarios" --> AS

    %% Flujos - Sistema → Actores
    AS -- "Póliza emitida\nNotificaciones\nEstado siniestro" --> Cliente
    AS -- "Reportes\nDashboard" --> Agente
    AS -- "Expediente siniestro\nEvaluación IA" --> Liquidador

    %% Flujos - Sistema ↔ Externos obligatorios
    AS -- "Solicitar score\nde manejo" --> DS
    DS -- "Puntaje del\nconductor" --> AS

    AS -- "Fotos del\nvehículo dañado" --> IA
    IA -- "Evaluación inicial\nde daños" --> AS

    AS -- "Búsqueda de\ntalleres / repuestos" --> Talleres
    Talleres -- "Disponibilidad\ny precios" --> AS

    AS -- "Trigger vencimiento\nde póliza" --> Alertas
    Alertas -- "Confirmación\nde envío" --> AS

    %% Flujos - Sistema ↔ Externos opcionales
    AS -- "Solicitud\nde cobro" --> Pagos
    Pagos -- "Confirmación\nde pago" --> AS

    AS -- "Enviar SMS / Push\n/ Email" --> Notif

    AS -- "Validar datos\ndel vehículo" --> Registros
    Registros -- "Datos del\nvehículo" --> AS

    %% Estilos
    style AS fill:#1a6b3c,color:#fff,stroke:#0d4a28,stroke-width:3px
    style Cliente fill:#2563eb,color:#fff,stroke:#1e40af
    style Agente fill:#2563eb,color:#fff,stroke:#1e40af
    style Liquidador fill:#2563eb,color:#fff,stroke:#1e40af
    style Admin fill:#2563eb,color:#fff,stroke:#1e40af
    style DS fill:#d97706,color:#fff,stroke:#92400e
    style IA fill:#d97706,color:#fff,stroke:#92400e
    style Talleres fill:#d97706,color:#fff,stroke:#92400e
    style Alertas fill:#d97706,color:#fff,stroke:#92400e
    style Pagos fill:#6b7280,color:#fff,stroke:#374151
    style Notif fill:#6b7280,color:#fff,stroke:#374151
    style Registros fill:#6b7280,color:#fff,stroke:#374151
```

## Referencias del diagrama

| Color | Tipo |
|-------|------|
| 🟢 Verde | Sistema central (AutoSeguro) |
| 🔵 Azul | Actores (personas que interactuan) |
| 🟠 Naranja | Sistemas externos obligatorios (mencionados en el enunciado) |
| ⚫ Gris | Sistemas externos opcionales (razonables segun el dominio) |

## Sistemas externos obligatorios

Mencionados explicitamente en el enunciado:
- **DriverScore**: servicio externo de puntuacion de habitos de manejo
- **Servicio IA Evaluacion de Danos**: evaluacion inicial de danos en siniestros por fotografias
- **Marketplace Talleres y Repuestos**: integracion con red de talleres
- **Alertas Vencimiento de Polizas**: sistema de notificacion de vencimientos

## Sistemas externos opcionales

Razonables para el dominio de seguros:
- **Gateway de Pagos**: cobro de primas y pagos de siniestros (dominio implica transacciones financieras)
- **Sistema de Notificaciones**: SMS / Push / Email para comunicacion con el cliente
- **Registros Vehiculares Gubernamentales**: validacion de dominio y datos del vehiculo asegurado
