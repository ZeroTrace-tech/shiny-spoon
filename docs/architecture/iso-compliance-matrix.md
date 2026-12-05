# Matriz de Cumplimiento ISO — RedArc

| Norma | Control | Implementación en RedArc | Componente responsable |
|-------|---------|--------------------------|------------------------|
| ISO 27001 A.5 | Políticas de seguridad | Política Zero Trust centralizada | Policy SVC |
| ISO 27001 A.6 | Organización de la seguridad | RBAC por roles y certificados X.509 | API Gateway |
| ISO 27001 A.8 | Gestión de activos | Inventario de dispositivos de red | Topology SVC |
| ISO 27001 A.9 | Control de acceso | mTLS + autenticación mutua | API Gateway / gRPC API |
| ISO 27001 A.10 | Criptografía | TLS 1.3, AES-256-GCM, firmas digitales | pkg/crypto |
| ISO 27001 A.12 | Seguridad de operaciones | Monitoreo en tiempo real, logs inmutables | Monitor SVC |
| ISO 27001 A.13 | Seguridad de comunicaciones | Redes segmentadas, eBPF/WFP | Policy SVC / Monitor SVC |
| ISO 27001 A.16 | Gestión de incidentes | Alertas en tiempo real, exportación a SIEM | Monitor SVC |
| NIST CSF | Identificar / Proteger / Detectar | Descubrimiento + políticas + monitoreo | Topology / Policy / Monitor |
| PCI-DSS | Req. 1, 2, 3, 4, 8, 10 | Firewalls, cifrado, autenticación, logs | Todos los componentes |
