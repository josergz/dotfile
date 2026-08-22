$fontPath = Join-Path $PSScriptRoot "..\fonts"

if (Test-Path $fontPath) {
    $fonts = Get-ChildItem $fontPath -Include *.ttf, *.otf -Recurse

    foreach ($font in $fonts) {
        $destination = "C:\Windows\Fonts\$($font.Name)"

        if (!(Test-Path $destination)) {
            Copy-Item $font.FullName $destination -Force

            # Registrar la fuente en el Registro de Windows
            $registryPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
            $fontName = $font.BaseName + " (TrueType)"

            Set-ItemProperty -Path $registryPath -Name $fontName -Value $font.Name

            Write-Host "Fuente instalada y registrada:" $font.Name -ForegroundColor Green
        } else {
            Write-Host "La fuente ya existe:" $font.Name -ForegroundColor Yellow
        }
    }
} else {
    Write-Host "No se encontró la carpeta fonts en: $fontPath" -ForegroundColor Red
}
