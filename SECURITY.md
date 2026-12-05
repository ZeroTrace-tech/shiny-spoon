# Política de Seguridad — RedArc

## Versiones soportadas

| Versión | Soportada | Notas |
|---------|-----------|-------|
| 1.0.x   | ✅ Sí     | Versión estable actual |
| < 1.0   | ❌ No     | Versiones preliminares sin soporte |

---

## 🔐 Cómo reportar una vulnerabilidad

Si descubres una vulnerabilidad de seguridad en RedArc, por favor repórtala de forma responsable:

1. **No publiques la vulnerabilidad públicamente** hasta que sea revisada y parcheada.
2. Envía un correo a: **security@zerotrace.tech** (o abre un issue privado en GitHub si dispones de la función de seguridad del repositorio).
3. Incluye la mayor cantidad de detalles posibles:
   - Descripción de la vulnerabilidad
   - Pasos para reproducirla
   - Versión afectada de RedArc
   - Entorno (SO, versión, arquitectura)
   - Impacto potencial y mitigaciones sugeridas

---

## ⏱️ Tiempos de respuesta

- **Acuse de recibo:** dentro de 48 horas hábiles.
- **Evaluación inicial:** dentro de 5 días hábiles.
- **Parche o actualización:** según gravedad (Crítico: 7 días; Alto: 14 días; Medio: 30 días; Bajo: próximo release).

---

## 🛡️ Medidas de seguridad implementadas

- **Zero Trust:** mTLS obligatorio entre todos los servicios.
- **Identidad:** certificados X.509 emitidos por CA interna.
- **Cifrado:** TLS 1.3 en tránsito, AES-256-GCM en reposo.
- **Aislamiento:** contenedores distroless, namespaces, cgroups, Windows Job Objects.
- **Auditoría:** logs inmutables con firma digital, exportación a SIEM.
- **Cumplimiento:** ISO/IEC 27001, 27002, 27005; NIST CSF; PCI-DSS.

---

## 🙏 Agradecimientos

Agradecemos a la comunidad de ciberseguridad y a los investigadores que ayuden a mejorar la seguridad de RedArc.
