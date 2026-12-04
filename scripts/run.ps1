# 运行仓库里的打包物（需要 VFP 6 运行时 DLL）
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$exe = Join-Path $root 'packaged\my game.exe'

if (-not (Test-Path $exe)) { throw "找不到 $exe" }

$dlls = @('VFP6R.DLL', 'VFP6RCHS.DLL', 'VFP6RENU.DLL')
$missing = @()
foreach ($d in $dlls) {
    if (-not (Test-Path (Join-Path (Split-Path $exe) $d))) { $missing += $d }
}
if ($missing.Count -gt 0) {
    Write-Host "缺少运行时：$($missing -join ', ')"
    Write-Host '从 Release 包里把这三个 DLL 复制到 packaged\ 再运行。'
    exit 1
}

Start-Process -FilePath $exe -WorkingDirectory (Split-Path $exe)