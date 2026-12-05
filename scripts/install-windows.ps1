# Install-Windows.ps1
$ErrorActionPreference = "Stop"
Write-Host "=== Instalando RedArc en Windows Server ===" -ForegroundColor Cyan

$InstallDir = "C:\Program Files\RedArc"
$DataDir = "C:\ProgramData\RedArc"
$ConfDir = "$DataDir\config"
$LogDir = "$DataDir\logs"

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
New-Item -ItemType Directory -Force -Path $ConfDir | Out-Null
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null

# Copiar binario (debe estar compilado como redarc.exe)
if (Test-Path ".\redarc.exe") {
  Copy-Item ".\redarc.exe" -Destination "$InstallDir\redarc.exe"
}

# Copiar configuración
Copy-Item "configs\windows\redarc.env" -Destination "$ConfDir\redarc.env"

# Instalar servicio con NSSM si existe
if (Get-Command nssm -ErrorAction SilentlyContinue) {
  nssm install RedArc "$InstallDir\redarc.exe"
  nssm set RedArc DisplayName "RedArc DevNet + DevSecOps Core"
  nssm set RedArc Description "Plataforma ultra ligera de configuración automatizada de redes con Zero Trust"
  nssm set RedArc Start SERVICE_AUTO_START
  nssm start RedArc
  Write-Host "Servicio RedArc instalado y iniciado." -ForegroundColor Green
} else {
  Write-Warning "NSSM no encontrado. Instálelo manualmente o use el instalador de RedArc."
}

Write-Host "=== Instalación completada ===" -ForegroundColor Cyan
