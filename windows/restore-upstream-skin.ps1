# Restore GPTBootAnimation assets from backup-before-messi
param([string]$InstallDir)
$ErrorActionPreference = 'Stop'
$name = 'GPTBootAnimation'
function Find-InstallDir {
  $run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
  $reg = (Get-ItemProperty -Path $run -Name $name -ErrorAction SilentlyContinue).$name
  if ($reg) {
    $d = Split-Path ($reg.Trim('"')) -Parent
    if (Test-Path (Join-Path $d "$name.exe")) { return $d }
  }
  $null
}
if (-not $InstallDir) { $InstallDir = Find-InstallDir }
if (-not $InstallDir) { throw '找不到 GPTBootAnimation 安装目录' }
$bak = Join-Path $InstallDir 'assets\backup-before-messi'
if (-not (Test-Path $bak)) { throw "没有备份目录: $bak" }
Get-Process $name -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Milliseconds 500
Copy-Item (Join-Path $bak '*') (Join-Path $InstallDir 'assets') -Force
Write-Host "已从备份恢复: $bak"
Start-Process (Join-Path $InstallDir "$name.exe")
