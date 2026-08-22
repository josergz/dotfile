# ==========================================
# 0. AUTO-ELEVACIÓN A ADMINISTRADOR
# ==========================================
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host "Solicitando permisos de Administrador..." -ForegroundColor Yellow

    # Determina si se está usando pwsh (PowerShell 7) o powershell (PowerShell 5.1)
    $powershellExe = (Get-Process -Id $PID).Path

    # Relanza el script elevado en el mismo directorio de trabajo
    Start-Process -FilePath $powershellExe `
                  -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" `
                  -WorkingDirectory $PSScriptRoot `
                  -Verb RunAs
    exit
}


# ==========================================
# 1. VERIFICACIÓN / INSTALACIÓN DE WINGET
# ==========================================
Write-Host "Verificando Winget..." -ForegroundColor Cyan

if (!(Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "Winget no encontrado. Instalando..." -ForegroundColor Yellow
    Invoke-WebRequest https://aka.ms/getwinget -OutFile winget.appxbundle
    Add-AppxPackage winget.appxbundle
    Remove-Item winget.appxbundle
}

# ==========================================
# 2. INSTALACIÓN / ACTUALIZACIÓN DE PROGRAMAS
# ==========================================
Write-Host "`nInstalando o actualizando programas con Winget..." -ForegroundColor Cyan

$packages = Join-Path $PSScriptRoot "..\packages.txt"

if (Test-Path $packages) {
    Get-Content $packages | Where-Object { $_.Trim() -ne "" -and -not $_.StartsWith("#") } | ForEach-Object {
        $pkg = $_.Trim()
        Write-Host "Procesando: $pkg..." -ForegroundColor Gray

        # Intenta actualizar si ya existe una versión previa instalada
        winget upgrade --id $pkg -e --silent --accept-package-agreements --accept-source-agreements 2>$null

        # Si el paquete no estaba instalado, procede a instalarlo
        if ($LASTEXITCODE -ne 0) {
            winget install --id $pkg -e --silent --accept-package-agreements --accept-source-agreements
        }
    }
} else {
    Write-Host "No se encontró el archivo packages.txt en: $packages" -ForegroundColor Red
}

# ==========================================
# 3. SCRIPTS SECUNDARIOS (GIT Y FUENTES)
# ==========================================
Write-Host "`nConfigurando Git..." -ForegroundColor Cyan
if (Test-Path "$PSScriptRoot/git-config.ps1") {
    & "$PSScriptRoot/git-config.ps1"
}

Write-Host "`nInstalando / Registrando fuentes..." -ForegroundColor Cyan
if (Test-Path "$PSScriptRoot/install-fonts.ps1") {
    & "$PSScriptRoot/install-fonts.ps1"
}

# ==========================================
# 4. MÓDULOS DE POWERSHELL (Terminal-Icons)
# ==========================================
Write-Host "`nVerificando módulos de PowerShell..." -ForegroundColor Cyan

if (-not (Get-Module -ListAvailable -Name Terminal-Icons)) {
    Install-Module Terminal-Icons -Repository PSGallery -Scope CurrentUser -Force -AllowClobber
    Write-Host "Terminal-Icons instalado correctamente." -ForegroundColor Green
} else {
    Update-Module Terminal-Icons -ErrorAction SilentlyContinue
    Write-Host "Terminal-Icons ya está presente y verificado/actualizado." -ForegroundColor Green
}

# ==========================================
# 5. SINCRONIZACIÓN DEL PERFIL DE POWERSHELL
# ==========================================
Write-Host "`nConfigurando perfil de PowerShell..." -ForegroundColor Cyan

$profileDir = Split-Path $PROFILE

if (!(Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
}

$sourceProfile = Join-Path $PSScriptRoot "..\powershell\Microsoft.PowerShell_profile.ps1"

if (Test-Path $sourceProfile) {
    Copy-Item $sourceProfile $PROFILE -Force
    Write-Host "Perfil sincronizado correctamente en: $PROFILE" -ForegroundColor Green
} else {
    Write-Host "No se encontró el archivo de perfil origen en: $sourceProfile" -ForegroundColor Yellow
}

Write-Host "`n¡Instalación y actualización completadas con éxito!" -ForegroundColor Green
Write-Host "Reinicia tu terminal o ejecuta '. `$PROFILE' para aplicar todos los cambios." -ForegroundColor Gray
