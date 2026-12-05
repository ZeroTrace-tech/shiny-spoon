# RedArc — DevNet + DevSecOps Core

Plataforma ultra ligera y ultra rápida para la **configuración automatizada de redes en tiempo real (milisegundos)**, con arquitectura **Zero Trust**, cifrado de extremo a extremo y cumplimiento de normas **ISO nacionales e internacionales**.

Diseñado para **Ingenieros de Redes y Telecomunicaciones, CISOs, Reclutadores y la comunidad de Ciberseguridad** del sector privado (bancos, minería, telecomunicaciones) y público (gobierno, municipalidades) en Perú, Latam, Europa y Asia.

---

## 🎯 Propósito

RedArc permite gestionar grandes masas de dispositivos de red de forma automatizada, aplicando políticas de seguridad en tiempo real, aislamiento de extremo a extremo y trazabilidad completa. Funciona sobre **Windows Server y Linux Server** (versiones antiguas y modernas) con consumo de recursos mínimos.

---

## 🧩 Arquitectura de Software

| Componente | Tipo | Responsabilidad |
|------------|------|-----------------|
| **API REST** | API 1 | Gestión de dispositivos, CRUD de redes, reportes ISO, dashboard |
| **API gRPC** | API 2 | Envío de comandos de configuración en tiempo real a nodos de red |
| **Net-Config SVC** | Microservicio 1 | Generación y despliegue automatizado de configuraciones de red |
| **Topology SVC** | Microservicio 2 | Descubrimiento de topología (LLDP, CDP, SNMP), mapeo nacional/internacional |
| **Policy SVC** | Microservicio 3 | Motores de políticas Zero Trust, cumplimiento ISO 27001/27002/27005, NIST, PCI-DSS |
| **Monitor SVC** | Microservicio 4 | Métricas en tiempo real, detección de anomalías, telemetría eBPF/WFP |

### Stack tecnológico

- **Lenguaje:** Go (Golang) — binarios estáticos, bajo consumo de RAM, compilación cruzada Windows/Linux
- **Comunicación:** gRPC + REST (Gin) + NATS JetStream / Redis Streams
- **Estado:** SQLite (embebido) + Redis (caché)
- **Seguridad de red:** eBPF (Linux) + Windows Filtering Platform (WFP)
- **Contenedores:** Docker distroless / scratch, K3s o Docker Compose
- **Observabilidad:** Prometheus + Grafana (agent mode)

---

## 🔒 Seguridad (Zero Trust, Extremo a Extremo, Aislamiento)

- **Zero Trust:** mTLS obligatorio entre microservicios, identidad basada en certificados X.509, RBAC granular, *never trust, always verify*.
- **Cifrado E2E:** TLS 1.3 para APIs, AES-256-GCM para datos en reposo, cifrado de configuraciones de red antes del envío.
- **Aislamiento:** contenedores distroless, namespaces de Linux, cgroups, Windows Job Objects, separación de red por VLAN/VPN.
- **Cumplimiento ISO:** matriz de controles ISO/IEC 27001, 27002, 27005; alineado con NIST CSF y PCI-DSS (banca).
- **Auditoría:** logs inmutables, firma digital de eventos, exportación a SIEM (Splunk, Elastic, Wazuh).

---

## 🖥️ Soporte multiplataforma

| SO | Versiones | Despliegue |
|----|-----------|------------|
| Linux Server | Ubuntu 20.04/22.04, Debian 11/12, RHEL 8/9, Alpine | systemd + Docker distroless + eBPF |
| Windows Server | 2019, 2022, 2025, Windows Server Core | NSSM / Windows Service + WFP + contenedores Windows |

---

## 🚀 Inicio rápido

### Linux (Ubuntu/Debian/RHEL)
```bash
chmod +x scripts/install-linux.sh
sudo ./scripts/install-linux.sh
sudo systemctl start redarc
sudo systemctl enable redarc
```

### Con Docker Compose
```bash
docker compose -f deploy/docker-compose.yml up -d
```

### Windows Server (PowerShell)
```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\scripts\install-windows.ps1
```

---

## 📂 Estructura del repositorio

```
shiny-spoon/
├── .github/workflows/      # CI/CD y escaneo de seguridad
├── src/                    # Código fuente (Go)
│   ├── gateway/            # API Gateway (Auth, mTLS, Rate Limiting)
│   ├── rest-api/           # API REST (Gestión)
│   ├── grpc-api/           # API gRPC (Control tiempo real)
│   ├── net-config-svc/     # MS 1: Configuración de red
│   ├── topology-svc/       # MS 2: Descubrimiento y topología
│   ├── policy-svc/         # MS 3: Políticas Zero Trust + ISO
│   └── monitor-svc/        # MS 4: Monitoreo y métricas
├── pkg/                    # Librerías compartidas (crypto, zerotrust, iso, isolation)
├── deploy/                 # Dockerfiles, docker-compose, k8s
├── configs/                # Configs por SO (linux, windows)
├── scripts/                # Scripts de instalación
├── docs/                   # Documentación para arquitectos y CISOs
├── tests/                  # Unitarias, integración y rendimiento
├── certs/                  # Certificados mTLS y CA interna
├── README.md
├── SECURITY.md
├── LICENSE
└── CHANGELOG.md
```

---

## 📜 Licencia

MIT License. Véase `LICENSE` para detalles.

---

## 🤝 Contribuir

Las pull requests son bienvenidas. Consulta `CONTRIBUTING.md` y `SECURITY.md` para reportar vulnerabilidades de forma responsable.

---

**RedArc** — Redes automatizadas, seguras y a escala nacional e internacional.
