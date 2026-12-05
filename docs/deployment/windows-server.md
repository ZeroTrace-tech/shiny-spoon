# Despliegue en Windows Server

## Requisitos
- Windows Server 2019 / 2022 / 2025 (incluido Server Core)
- PowerShell 5.1+
- NSSM (Non-Sucking Service Manager)

## Pasos
```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\scripts\install-windows.ps1
```

## Verificación
```powershell
Invoke-RestMethod http://localhost:8080/health
```
