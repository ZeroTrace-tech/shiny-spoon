<div align="center">
  <h1>🥄 RedArc — DevNet + DevSecOps Core</h1>
  <p><b>Plataforma ultra ligera y ultra rápida para la configuración automatizada de redes en tiempo real (milisegundos).</b></p>

  <p>
    <a href="https://github.com/ZeroTrace-tech/shiny-spoon/stargazers"><img src="https://img.shields.io/github/stars/ZeroTrace-tech/shiny-spoon?style=flat-square" alt="GitHub stars"/></a>
    <a href="https://github.com/ZeroTrace-tech/shiny-spoon/network/members"><img src="https://img.shields.io/github/forks/ZeroTrace-tech/shiny-spoon?style=flat-square" alt="GitHub forks"/></a>
    <a href="https://github.com/ZeroTrace-tech/shiny-spoon/issues"><img src="https://img.shields.io/github/issues/ZeroTrace-tech/shiny-spoon?style=flat-square" alt="GitHub issues"/></a>
    <a href="LICENSE"><img src="https://img.shields.io/github/license/ZeroTrace-tech/shiny-spoon?style=flat-square" alt="License"/></a>
    <a href="https://github.com/ZeroTrace-tech/shiny-spoon/actions"><img src="https://img.shields.io/github/actions/workflow/status/ZeroTrace-tech/shiny-spoon/ci-cd.yml?branch=main&label=CI/CD&style=flat-square" alt="CI/CD"/></a>
  </p>

  <p>
    <b>Para</b>: Ingenieros de Redes y Telecomunicaciones · CISOs · Reclutadores · Comunidad de Ciberseguridad<br>
    <b>Sectores</b>: Bancos, Minería, Telecomunicaciones, Gobierno, Municipalidades (Perú, Latam, Europa, Asia)
  </p>
</div>

---

## 📖 Tabla de Contenidos

- [🎯 Propósito](#-propósito)
- [✨ Características principales](#-características-principales)
- [🏗️ Arquitectura de Software](#️-arquitectura-de-software)
- [🛠️ Stack Tecnológico](#️-stack-tecnológico)
- [🖥️ Soporte Multiplataforma](#-soporte-multiplataforma)
- [🔒 Seguridad y Zero Trust](#-seguridad-y-zero-trust)
- [📋 Cumplimiento Normativo](#-cumplimiento-normativo)
- [🚀 Inicio Rápido](#-inicio-rápido)
- [📂 Estructura del Repositorio](#-estructura-del-repositorio)
- [🗺️ Roadmap](#️-roadmap)
- [🤝 Contribuir](#-contribuir)
- [📜 Licencia](#-licencia)
- [📞 Contacto](#-contacto)

---

## 🎯 Propósito

**RedArc** es una plataforma **DevNet + DevSecOps** diseñada para la **configuración automatizada de redes a gran escala** en tiempo real. Permite a arquitectos de red, ingenieros de telecomunicaciones y equipos de seguridad gestionar miles de dispositivos de forma centralizada, aplicando políticas de **Zero Trust**, cifrado de extremo a extremo y trazabilidad completa.

Está optimizado para ejecutarse en **servidores antiguos y modernos** (Linux y Windows Server) con un consumo mínimo de recursos, ofreciendo respuestas en **milisegundos**.

---

## ✨ Características Principales

| Categoría | Característica |
|-----------|----------------|
| ⚡ **Rendimiento** | Respuestas en milisegmenos, binarios estáticos, bajo uso de RAM (<128 MB por servicio) |
| 🌐 **Conectividad** | 2 APIs (REST + gRPC) y 4 microservicios para control total de la red |
| 🔐 **Seguridad** | Zero Trust, mTLS obligatorio, cifrado E2E (TLS 1.3 + AES-256-GCM) |
| 🧩 **Automatización** | Generación y despliegue de configuraciones de red sin intervención manual |
| 🔍 **Descubrimiento** | Mapeo de topología nacional e internacional (LLDP, CDP, SNMP) |
| 📊 **Monitoreo** | Métricas en tiempo real, detección de anomalías, exportación a SIEM |
| 🪟 **Multi-SO** | Compatible con Linux Server y Windows Server (incluyendo versiones antiguas) |
| 📜 **Cumplimiento** | ISO/IEC 27001, 27002, 27005; NIST CSF; PCI-DSS |

---

## 🏗️ Arquitectura de Software

RedArc está compuesto por **2 APIs** y **4 microservicios** orquestados a través de un API Gateway con políticas de Zero Trust.

```text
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
│ MS1  │    │ MS2  │    │ MS3  │  │TIME │
└──┬──┘    └──┬──┘    └──┬──┘    └──┬──┘
   │          │          │          │
   └──────────┴──────────┴──────────┘
              │
       ┌──────▼──────┐
       │ STATE/CONFIG│
       │ (SQLite+Redis)│
       └─────────────┘
```

### Responsabilidades por Componente

| Componente | Tipo | Responsabilidad |
|------------|------|-----------------|
| **API REST** | API 1 | Gestión de dispositivos, CRUD de redes, reportes ISO, dashboard |
| **API gRPC** | API 2 | Envío de comandos de configuración en tiempo real a nodos de red |
| **Net-Config SVC** | Microservicio 1 | Generación y despliegue automatizado de configuraciones de red |
| **Topology SVC** | Microservicio 2 | Descubrimiento de topología (LLDP, CDP, SNMP), mapeo nacional/internacional |
| **Policy SVC** | Microservicio 3 | Motores de políticas Zero Trust, cumplimiento ISO/NIST/PCI-DSS |
| **Monitor SVC** | Microservicio 4 | Métricas en tiempo real, detección de anomalías, telemetría eBPF/WFP |

---

## 🛠️ Stack Tecnológico

| Capa | Tecnología | Justificación |
|------|------------|---------------|
| **Lenguaje** | Go (Golang) 1.22+ | Binarios estáticos, concurrencia nativa, compilación cruzada Windows/Linux |
| **API REST** | Gin / Echo | Alto throughput, bajo latencia |
| **API gRPC** | gRPC-go | Comunicación eficiente entre servicios en tiempo real |
| **Mensajería** | NATS JetStream / Redis Streams | Pub/Sub ligero en milisegundos |
| **Estado** | SQLite (embebido) + Redis | Cero dependencia externa para nodos edge; caché rápida |
| **Seguridad de red** | eBPF (Linux) + WFP (Windows) | Aislamiento y firewall en kernel, Zero Trust en tiempo real |
| **Contenedores** | Docker distroless / scratch | Imágenes mínimas, superficie de ataque reducida |
| **Orquestación** | Docker Compose / K3s | Despliegue ligero en servidores antiguos y modernos |
| **Observabilidad** | Prometheus + Grafana | Métricas y dashboards en tiempo real |

---

## 🖥️ Soporte Multiplataforma

| Sistema Operativo | Versiones Soportadas | Método de Despliegue |
|-------------------|----------------------|----------------------|
| **Linux Server** | Ubuntu 20.04/22.04, Debian 11/12, RHEL 8/9, Alpine Linux | systemd + Docker distroless + eBPF |
| **Windows Server** | 2019, 2022, 2025, Windows Server Core | NSSM / Windows Service + WFP + contenedores Windows |

---

## 🔒 Seguridad y Zero Trust

RedArc implementa un modelo de **Zero Trust** estricto (*never trust, always verify*):

- **mTLS obligatorio** entre todos los microservicios y APIs.
- **Identidad basada en certificados X.509** emitidos por CA interna.
- **RBAC granular** para control de acceso por roles.
- **Cifrado de extremo a extremo**: TLS 1.3 en tránsito, AES-256-GCM en reposo.
- **Aislamiento de contenedores**: distroless, namespaces de Linux, cgroups, Windows Job Objects.
- **Auditoría inmutable**: logs firmados digitalmente, exportación a SIEM (Splunk, Elastic, Wazuh).

---

## 📋 Cumplimiento Normativo

| Norma | Ámbito | Implementación |
|-------|--------|----------------|
| ISO/IEC 27001:2022 | Gestión de seguridad de la información | Controles A.5 a A.16 |
| ISO/IEC 27002:2022 | Controles de seguridad | Políticas y procedimientos |
| ISO/IEC 27005:2018 | Gestión de riesgos de seguridad | Evaluación y tratamiento de riesgos |
| NIST CSF v2.0 | Marco de ciberseguridad | Identificar, Proteger, Detectar, Responder, Recuperar |
| PCI-DSS v4.0 | Seguridad de datos de tarjetas | Relevante para sector bancario |

---

## 🚀 Inicio Rápido

### Opción A: Linux (Ubuntu / Debian / RHEL)

```bash
# 1. Clonar el repositorio
git clone https://github.com/ZeroTrace-tech/shiny-spoon.git
cd shiny-spoon

# 2. Dar permisos y ejecutar el instalador
chmod +x scripts/install-linux.sh
sudo ./scripts/install-linux.sh

# 3. Iniciar el servicio
sudo systemctl start redarc
sudo systemctl enable redarc

# 4. Verificar
curl http://localhost:8080/health
```

### Opción B: Docker Compose (Multiplataforma)

```bash
docker compose -f deploy/docker-compose.yml up -d
```

### Opción C: Windows Server (PowerShell)

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\scripts\install-windows.ps1
```

> **Nota:** Los binarios se compilan para Linux y Windows desde el mismo código fuente gracias a la compilación cruzada de Go.

---

## 📂 Estructura del Repositorio

```
shiny-spoon/
├── .github/workflows/          # CI/CD, escaneo de seguridad y releases
├── docs/
│   ├── architecture/           # Documentación de arquitectura y Zero Trust
│   ├── api-specs/              # Especificaciones REST y gRPC
│   └── deployment/             # Guías de despliegue por SO
├── src/
│   ├── gateway/                # API Gateway (Auth, mTLS, Rate Limiting)
│   ├── rest-api/               # API REST (Gestión)
│   ├── grpc-api/               # API gRPC (Control tiempo real)
│   ├── net-config-svc/         # MS 1: Configuración de red
│   ├── topology-svc/           # MS 2: Descubrimiento y topología
│   ├── policy-svc/             # MS 3: Políticas Zero Trust + ISO
│   └── monitor-svc/            # MS 4: Monitoreo y métricas
├── pkg/                        # Librerías compartidas (crypto, zerotrust, iso, isolation)
├── deploy/                     # Dockerfiles, docker-compose, manifiestos K8s
├── configs/                    # Archivos de entorno por SO (linux, windows)
├── scripts/                    # Scripts de instalación (Linux y Windows)
├── tests/                      # Pruebas unitarias, integración y rendimiento
├── certs/                      # Certificados mTLS y CA interna
├── README.md
├── SECURITY.md
├── LICENSE
└── CHANGELOG.md
```

---

## 🗺️ Roadmap

- [ ] **v1.0.0** — Esqueleto base: 2 APIs + 4 microservicios, Docker, Zero Trust
- [ ] **v1.1.0** — Implementación completa de Net-Config SVC con templates de red
- [ ] **v1.2.0** — Topology SVC con descubrimiento LLDP/CDP/SNMP
- [ ] **v1.3.0** — Policy SVC con motor de reglas Zero Trust y cumplimiento ISO
- [ ] **v1.4.0** — Monitor SVC con métricas eBPF/WFP y alertas en tiempo real
- [ ] **v2.0.0** — Dashboard web, CLI oficial y marketplace de políticas

---

## 🤝 Contribuir

Las contribuciones son bienvenidas. Para contribuir:

1. Haz un **fork** del repositorio.
2. Crea una rama: `git checkout -b feature/nombre-de-tu-feature`
3. Realiza tus cambios y haz commit: `git commit -m "feat: descripción del cambio"`
4. Sube tu rama: `git push origin feature/nombre-de-tu-feature`
5. Abre un **Pull Request** describiendo los cambios.

Por favor, lee [CONTRIBUTING.md](CONTRIBUTING.md) y [SECURITY.md](SECURITY.md) antes de contribuir.

---

## 📜 Licencia

Este proyecto está bajo la **Licencia MIT**. Consulta el archivo [LICENSE](LICENSE) para más detalles.

---

## 📞 Contacto y Soporte

- 🐛 **Reportar errores:** Abre un issue en GitHub
- 🔐 **Vulnerabilidades de seguridad:** security@zerotrace.tech (ver [SECURITY.md](SECURITY.md))
- 💬 **Dudas generales:** Abre un debate en la pestaña Discussions del repositorio

---

<div align="center">
  <p><b>RedArc</b> — Redes automatizadas, seguras y a escala nacional e internacional.</p>
  <p>Hecho con ❤️ por <b>ZeroTrace-tech</b> · <i>shiny-spoon</i></p>
</div>
