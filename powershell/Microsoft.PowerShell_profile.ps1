$env:POSH_NO_AUTOUPDATE = 'true'

# Generar y cargar caché de Oh My Posh con el tema ys
$poshCache = "$HOME\.oh-my-posh.ps1"
if (-not (Test-Path $poshCache)) {
    oh-my-posh init pwsh --config "https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/ys.omp.json" --print > $poshCache
}
. $poshCache

# Carga diferida de Terminal-Icons (sirve para 'ls' y 'dir')
function ls {
    Remove-Item function:ls, function:dir -ErrorAction SilentlyContinue
    Import-Module Terminal-Icons
    ls @args
}
Set-Alias -Name dir -Value ls -Option AllScope -Force
