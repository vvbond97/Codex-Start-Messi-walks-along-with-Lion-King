# 1) Install official GPTBootAnimation Windows build (wynneceles)
# 2) Swap in Messi×lion videos + recommended config
# Needs network. Animation footage from upstream is replaced immediately and not kept for redistribution from this package.
param([string]$Dir, [double]$Opacity = 0.18)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$tag = 'gpt-v1.3.0'
$url = "https://github.com/wynneceles/ai-boot-animations/releases/download/$tag/GPTBootAnimation-Windows.zip"
if ($env:GBA_ZIP_URL) { $url = $env:GBA_ZIP_URL }
if (-not $Dir) { $Dir = $env:GBA_DIR }
if (-not $Dir) {
  $disks = @(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -ErrorAction SilentlyContinue | Where-Object { $_.DeviceID -ne $env:SystemDrive -and $_.FreeSpace -gt 1GB } | Sort-Object FreeSpace -Descending)
  foreach ($d in $disks) { $p = "$($d.DeviceID)\AIBootAnimations"; try { New-Item -ItemType Directory -Force -Path $p | Out-Null; $Dir = $p; break } catch {} }
  if (-not $Dir) { $Dir = "$env:LOCALAPPDATA\Programs" }
}
$tmp = Join-Path $Dir ('.gba-messi-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
try {
  Write-Host "下载上游 GPTBootAnimation Windows 包 (~49MB)…"
  Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile "$tmp\pkg.zip"
  Expand-Archive -Path "$tmp\pkg.zip" -DestinationPath "$tmp\pkg" -Force
  $inst = Get-ChildItem -Path "$tmp\pkg" -Recurse -Filter 'install.ps1' | Select-Object -First 1
  if (-not $inst) { throw '压缩包里找不到 install.ps1' }
  if ((Get-Content $inst.FullName -Raw) -match '\[string\]\$Dir') {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $inst.FullName -Dir $Dir
  } else {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $inst.FullName
  }
} finally {
  Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'apply-messi-skin.ps1') -Opacity $Opacity
