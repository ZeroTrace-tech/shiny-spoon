# Instalación de RedArc como servicio Windows con NSSM
$ServiceName = "RedArc"
$BinaryPath = "C:\Program Files\RedArc\redarc.exe"
$ConfigPath = "C:\ProgramData\RedArc\redarc.env"

nssm install $ServiceName $BinaryPath
nssm set $ServiceName DisplayName "RedArc DevNet + DevSecOps Core"
nssm set $ServiceName Description "Plataforma ultra ligera de configuración automatizada de redes con Zero Trust"
nssm set $ServiceName Start SERVICE_AUTO_START
nssm set $ServiceName AppEnvironmentFile $ConfigPath
nssm start $ServiceName
