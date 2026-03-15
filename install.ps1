Write-Host "Iniciando instalación del entorno..."

$setupScript = Join-Path $PSScriptRoot "scripts/setup.ps1"

& $setupScript