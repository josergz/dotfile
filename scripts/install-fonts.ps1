$fontPath = Join-Path $PSScriptRoot "..\fonts"

Get-ChildItem $fontPath -Filter *.ttf | ForEach-Object {

    $destination = "C:\Windows\Fonts\$($_.Name)"

    if (!(Test-Path $destination)) {

        Copy-Item $_.FullName $destination

        Write-Host "Fuente instalada:" $_.Name
    }
}