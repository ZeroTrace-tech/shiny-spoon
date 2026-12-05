# Modelo Zero Trust — RedArc

## Principios fundamentales

1. **Nunca confíes, verifica siempre** — Cada solicitud entre microservicios, APIs y nodos de red debe ser autenticada y autorizada.
2. **Acceso con privilegios mínimos** — Identidades basadas en certificados X.509 con RBAC granular.
3. **Suponer brecha** — Asumir que la red interna está comprometida; todo el tráfico se cifra y se inspecciona.

## Implementación técnica

- **mTLS obligatorio** entre todos los microservicios (gateway, REST, gRPC, Net-Config, Topology, Policy, Monitor).
- **Identidad de servicio**: certificados X.509 emitidos por la CA interna de RedArc (`certs/`).
- **Políticas de acceso**: definidas en `src/policy-svc/` con motor de reglas inspirado en OPA/Regula.
- **Cifrado de extremo a extremo**: TLS 1.3 en tránsito, AES-256-GCM en reposo.
- **Aislamiento de red**: nombres de servicio aislados por Docker network/K8s namespace; eBPF (Linux) y WFP (Windows) aplican microsegmentación en el kernel.

## Cumplimiento normativo

- ISO/IEC 27001:2022 — Gestión de seguridad de la información.
- ISO/IEC 27002:2022 — Controles de seguridad.
- ISO/IEC 27005:2018 — Gestión de riesgos de seguridad.
- NIST CSF v2.0 — Identificar, Proteger, Detectar, Responder, Recuperar.
- PCI-DSS v4.0 — Relevante para sector bancario.
