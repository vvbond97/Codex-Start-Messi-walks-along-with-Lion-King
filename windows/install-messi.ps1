# Build & install Messi×lion Codex/ChatGPT boot helper on Windows 10/11.
# Compiles the GPL-3.0 helper (forked from wynneceles/ai-boot-animations) with our fan-made videos.
# Usage:
#   powershell -ExecutionPolicy Bypass -File .\windows\install-messi.ps1
# Optional: $env:GBA_DIR = 'D:\AIBootAnimations'
param([string]$Dir, [double]$Opacity = 0.18)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
# Point build at our assets (already under windows\assets)
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'install.ps1') -Dir $Dir

# After install, force recommended config
$cfgDir = Join-Path $env:APPDATA 'GPTBootAnimation'
New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null
$cfgRec = Join-Path (Split-Path $here -Parent) 'config\config.recommended.json'
$json = Get-Content $cfgRec -Raw -Encoding UTF8 | ConvertFrom-Json
$json.residualAlpha = $Opacity
($json | ConvertTo-Json -Depth 6) | Set-Content -Path (Join-Path $cfgDir 'config.json') -Encoding UTF8
Write-Host "Messi×lion 默认配置已写入（透明度 $([int]($Opacity*100))%）。可用托盘滑条随时改。"
