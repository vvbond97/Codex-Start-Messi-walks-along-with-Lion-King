# Apply Messi×lion v11 intro/loop onto an installed GPTBootAnimation (Windows).
# Does NOT modify ChatGPT/Codex app files. Backs up previous assets once.
# Usage (from extracted package):
#   powershell -ExecutionPolicy Bypass -File .\windows\apply-messi-skin.ps1
param(
  [string]$InstallDir,
  [double]$Opacity = 0.18
)
$ErrorActionPreference = 'Stop'
$name = 'GPTBootAnimation'
$pkgRoot = Split-Path $PSScriptRoot -Parent
$srcIntro = Join-Path $pkgRoot 'assets\intro.mp4'
$srcLoop  = Join-Path $pkgRoot 'assets\loop.mp4'
$cfgRec   = Join-Path $pkgRoot 'config\config.recommended.json'
if (-not (Test-Path $srcIntro)) { throw "找不到 $srcIntro" }
if (-not (Test-Path $srcLoop))  { throw "找不到 $srcLoop" }

function Find-InstallDir {
  $run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
  $reg = (Get-ItemProperty -Path $run -Name $name -ErrorAction SilentlyContinue).$name
  if ($reg) {
    $d = Split-Path ($reg.Trim('"')) -Parent
    if (Test-Path (Join-Path $d "$name.exe")) { return $d }
  }
  $candidates = @(
    "$env:LOCALAPPDATA\Programs\$name",
    'D:\AIBootAnimations\GPTBootAnimation',
    'E:\AIBootAnimations\GPTBootAnimation',
    'F:\AIBootAnimations\GPTBootAnimation'
  )
  foreach ($c in $candidates) { if (Test-Path (Join-Path $c "$name.exe")) { return $c } }
  Get-ChildItem -Path '?:\AIBootAnimations\GPTBootAnimation' -ErrorAction SilentlyContinue |
    Where-Object { Test-Path (Join-Path $_.FullName "$name.exe") } |
    Select-Object -First 1 -ExpandProperty FullName
}

if (-not $InstallDir) { $InstallDir = Find-InstallDir }
if (-not $InstallDir -or -not (Test-Path (Join-Path $InstallDir "$name.exe"))) {
  throw "未找到已安装的 GPTBootAnimation。请先安装上游工具，或改用 .\install-messi.ps1 从源码编译安装。"
}

Write-Host "目标安装目录: $InstallDir"
Get-Process $name -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Milliseconds 600

$assets = Join-Path $InstallDir 'assets'
New-Item -ItemType Directory -Force -Path $assets | Out-Null
$bak = Join-Path $assets 'backup-before-messi'
if (-not (Test-Path $bak)) {
  New-Item -ItemType Directory -Force -Path $bak | Out-Null
  foreach ($f in @('intro.mp4','loop.mp4','loop-x2.mp4')) {
    $p = Join-Path $assets $f
    if (Test-Path $p) { Copy-Item $p (Join-Path $bak $f) -Force }
  }
  Write-Host "已备份原动画到 $bak"
}

Copy-Item $srcIntro (Join-Path $assets 'intro.mp4') -Force
Copy-Item $srcLoop  (Join-Path $assets 'loop.mp4') -Force
# Prefer single loop.mp4 over stale loop-x2 of the old animation
if (Test-Path (Join-Path $assets 'loop-x2.mp4')) {
  Remove-Item (Join-Path $assets 'loop-x2.mp4') -Force
  Write-Host '已移除旧的 loop-x2.mp4（避免仍播上游龙娘循环）'
}

# Write / merge config
$cfgDir = Join-Path $env:APPDATA $name
New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null
$cfgPath = Join-Path $cfgDir 'config.json'
$json = Get-Content $cfgRec -Raw -Encoding UTF8 | ConvertFrom-Json
$json.residualAlpha = $Opacity
# Preserve some user prefs if config exists
if (Test-Path $cfgPath) {
  try {
    $old = Get-Content $cfgPath -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($null -ne $old.introVolume) { $json.introVolume = $old.introVolume }
    if ($null -ne $old.playIntro) { $json.playIntro = $old.playIntro }
    if ($null -ne $old.loopBackground) { $json.loopBackground = $old.loopBackground }
  } catch {}
}
($json | ConvertTo-Json -Depth 6) | Set-Content -Path $cfgPath -Encoding UTF8
Write-Host "已写入配置 $cfgPath （residualAlpha=$Opacity, fadeStartSeconds=$($json.fadeStartSeconds), showSubtitles=$($json.showSubtitles)）"

Start-Process (Join-Path $InstallDir "$name.exe") -ArgumentList '--settings'
Write-Host ''
Write-Host '✅ Messi×lion 皮肤已套用。'
Write-Host '   · 托盘 🌙 →「背景不透明度」可随时拖动（推荐 12%–25%，默认约 18%）'
Write-Host '   · 打开 ChatGPT / Codex 桌面端即可播开屏；循环层点击穿透，不挡打字'
Write-Host '   · 恢复原动画：.\restore-upstream-skin.ps1'
