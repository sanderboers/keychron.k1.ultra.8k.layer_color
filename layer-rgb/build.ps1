param([string]$Shield = "keychron_k1_ultra_ansi")
. (Join-Path $PSScriptRoot "common.ps1")

Invoke-ZmkContainer "build.sh" -ExtraArgs @($Shield)
Write-Host ">> firmware: $(Join-Path $PSScriptRoot "output\${Shield}_layer_rgb.bin")"
