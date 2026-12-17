$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$dir = Join-Path $PSScriptRoot '..\assets\fonts'
New-Item -ItemType Directory -Force $dir | Out-Null
$font = Join-Path $dir 'Vazirmatn-Variable.woff2'
$license = Join-Path $dir 'OFL.txt'
function ValidFont($path) {
  if (!(Test-Path $path)) { return $false }
  $b = [IO.File]::ReadAllBytes($path)
  return ($b.Length -gt 4 -and [Text.Encoding]::ASCII.GetString($b,0,4) -eq 'wOF2')
}
if ((ValidFont $font) -and (Test-Path $license) -and ((Get-Content $license -Raw) -match 'SIL OPEN FONT LICENSE')) { exit 0 }
$base = 'https://raw.githubusercontent.com/rastikerdar/vazirmatn/v33.003'
try {
  Invoke-WebRequest -UseBasicParsing -TimeoutSec 45 -Uri "$base/fonts/webfonts/Vazirmatn%5Bwght%5D.woff2" -OutFile "$font.tmp"
  Invoke-WebRequest -UseBasicParsing -TimeoutSec 45 -Uri "$base/OFL.txt" -OutFile "$license.tmp"
  if (!(ValidFont "$font.tmp") -or !((Get-Content "$license.tmp" -Raw) -match 'SIL OPEN FONT LICENSE')) { throw 'Invalid font or license.' }
  Move-Item -Force "$font.tmp" $font
  Move-Item -Force "$license.tmp" $license
  Write-Host 'Local Vazirmatn installed.'
} finally { Remove-Item "$font.tmp", "$license.tmp" -ErrorAction SilentlyContinue }
