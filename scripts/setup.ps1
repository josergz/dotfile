Write-Host "Verificando Winget..."

if (!(Get-Command winget -ErrorAction SilentlyContinue)) {

    Write-Host "Winget no encontrado. Instalando..."

    Invoke-WebRequest https://aka.ms/getwinget -OutFile winget.appxbundle
    Add-AppxPackage winget.appxbundle

    Remove-Item winget.appxbundle
}

Write-Host "Instalando programas..."

$packages = Join-Path $PSScriptRoot "..\packages.txt"

Get-Content $packages | ForEach-Object {

    Write-Host "Instalando $_"

    winget install $_ `
    -e `
    --silent `
    --accept-package-agreements `
    --accept-source-agreements
}

Write-Host "Configurando Git..."

& "$PSScriptRoot/git-config.ps1"

Write-Host "Instalando fuentes..."

& "$PSScriptRoot/install-fonts.ps1"

Write-Host "Instalando módulos PowerShell..."

Remove-Module Terminal-Icons -ErrorAction SilentlyContinue

Install-Module Terminal-Icons `
-Repository PSGallery `
-AllowClobber `
-Force

Write-Host "Configurando perfil PowerShell..."

$profileDir = Split-Path $PROFILE

if (!(Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force
}

Copy-Item `
"$PSScriptRoot/../powershell/Microsoft.PowerShell_profile.ps1" `
"$PROFILE" `
-Force

Write-Host "Instalación terminada. Reinicia la terminal."