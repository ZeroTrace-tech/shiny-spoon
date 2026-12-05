# Arquitectura de Software — RedArc

## Visión general

RedArc es una plataforma DevNet + DevSecOps compuesta por **2 APIs** y **4 microservicios** comunicados mediante una capa de mensajería ligera (NATS / Redis) y un API Gateway que impone políticas de Zero Trust.

```
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│   API REST  │  │  API gRPC   │  │ WebSocket   │   ← 2 APIs
└──────┬──────┘  └──────┬──────┘  └──────┬──────┘
       │                │                │
       └────────┬───────┴───────┬────────┘
                │               │
         ┌──────▼──────┐  ┌─────▼──────┐
         │  API GATEWAY│  │  Zero Trust│
         │  (Auth+mTLS)│  │   RBAC     │
         └──────┬──────┘  └─────┬──────┘
                │               │
   ┌────────────┼────────────┼────────────┐
   │            │            │            │
┌──▼──┐    ┌──▼──┐    ┌──▼──┐    ┌──▼──┐
│NET- │    │TOPO │    │POLICY│   │MONIT│
│CONFIG│   │DISCOV│   │ZERO TR│  │REAL- │
│  MS1 │    │  MS2 │    │  MS3 │  │TIME │
└──┬──┘    └──┬──┘    └──┬──┘    └──┬──┘
   │          │          │          │
   └──────────┴──────────┴──────────┘
              │
       ┌──────▼──────┐
       │ STATE/CONFIG│
       │(SQLite+Redis)│
       └─────────────┘
```

---

## Responsabilidades por capa

| Capa | Componentes | Función principal |
|------|-------------|-------------------|
| Edge / Ingress | API Gateway, API REST, API gRPC | Autenticación, autorización, rate limiting, terminación TLS |
| Lógica de negocio | Net-Config SVC, Topology SVC, Policy SVC, Monitor SVC | Generación de configs, descubrimiento, políticas Zero Trust, monitoreo |
| Persistencia | SQLite, Redis | Estado embebido, caché, colas de mensajería |
| Infraestructura | Docker distroless, systemd, NSSM, eBPF/WFP | Despliegue en Linux y Windows Server |

---

## Principios de diseño

1. **Ultra ligero:** binarios estáticos < 20 MB, uso de RAM < 128 MB por servicio.
2. **Ultra rápido:** respuestas en milisegundos para configuración y telemetría.
3. **Multiplataforma:** compilación cruzada para Linux (amd64/arm64) y Windows (amd64).
4. **Seguro por diseño:** Zero Trust, mTLS, cifrado E2E, aislamiento de contenedores.
5. **Observable:** métricas Prometheus, logs estructurados, trazabilidad de auditoría.

---

## Cumplimiento normativo

- ISO/IEC 27001:2022 — Gestión de seguridad de la información.
- ISO/IEC 27002:2022 — Controles de seguridad.
- ISO/IEC 27005:2018 — Gestión de riesgos.
- NIST CSF v2.0 — Identificar, Proteger, Detectar, Responder, Recuperar.
- PCI-DSS v4.0 — Relevante para sector bancario.
