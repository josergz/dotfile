$env:POSH_NO_AUTOUPDATE = 'true'

# Carga de Oh My Posh desde caché
. $HOME\.oh-my-posh.ps1

# Carga diferida de Terminal-Icons (sirve para 'ls' y 'dir')
function ls {
    Remove-Item function:ls, function:dir -ErrorAction SilentlyContinue
    Import-Module Terminal-Icons
    ls @args
}
Set-Alias -Name dir -Value ls -Option AllScope -Force