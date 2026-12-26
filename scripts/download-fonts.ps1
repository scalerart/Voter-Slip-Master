$ErrorActionPreference = 'Stop'
$Root = Split-Path $PSScriptRoot -Parent
$EngineFonts = Join-Path $Root 'python-engine\voterslip_engine\fonts'
$PublicFonts = Join-Path $Root 'public\fonts'
New-Item -ItemType Directory -Force -Path $EngineFonts, $PublicFonts | Out-Null
$Fonts = @(
  @{ Name='HindSiliguri-Regular.ttf'; Url='https://raw.githubusercontent.com/google/fonts/main/ofl/hindsiliguri/HindSiliguri-Regular.ttf' },
  @{ Name='BalooDa2.ttf'; Url='https://raw.githubusercontent.com/google/fonts/main/ofl/balooda2/BalooDa2%5Bwght%5D.ttf' },
  @{ Name='TiroBangla-Regular.ttf'; Url='https://raw.githubusercontent.com/google/fonts/main/ofl/tirobangla/TiroBangla-Regular.ttf' },
  @{ Name='Kalpurush.ttf'; Url='https://archive.org/download/kalpurush/kalpurush.ttf' }
)
foreach ($Font in $Fonts) {
  $Destination = Join-Path $EngineFonts $Font.Name
  if (-not (Test-Path $Destination)) {
    Write-Host "Downloading $($Font.Name)..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $Font.Url -OutFile $Destination -UseBasicParsing
  }
  $Bytes = [System.IO.File]::ReadAllBytes($Destination)
  if ($Bytes.Length -lt 4096 -or !((($Bytes[0] -eq 0 -and $Bytes[1] -eq 1 -and $Bytes[2] -eq 0 -and $Bytes[3] -eq 0)) -or (($Bytes[0] -eq 79 -and $Bytes[1] -eq 84 -and $Bytes[2] -eq 84 -and $Bytes[3] -eq 79)))) {
    Remove-Item $Destination -Force -ErrorAction SilentlyContinue
    throw "Downloaded font failed TTF/OTF validation: $($Font.Name)"
  }
  Copy-Item $Destination (Join-Path $PublicFonts $Font.Name) -Force
}
# Copy the two Noto families already bundled with the project to the UI assets.
Copy-Item (Join-Path $EngineFonts 'NotoSansBengali-Regular.ttf') (Join-Path $PublicFonts 'NotoSansBengali-Regular.ttf') -Force
Copy-Item (Join-Path $EngineFonts 'NotoSansBengali-Bold.ttf') (Join-Path $PublicFonts 'NotoSansBengali-Bold.ttf') -Force
Write-Host 'Font pack is ready (6 families).' -ForegroundColor Green
