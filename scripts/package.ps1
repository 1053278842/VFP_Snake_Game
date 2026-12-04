# 把 packaged 目录 + VFP 6 运行时 + 启动器打成一个自解压 exe
# 需要：7-Zip 的 7z.exe / 7z.sfx，以及 packaged\my game.exe
param(
    [string]$SevenZip = 'C:\Program Files\7-Zip\7z.exe',
    [string]$SfxModule = 'C:\Program Files\7-Zip\7z.sfx',
    [string]$RuntimeDir = '',
    [string]$Version = '1.0.0'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root 'dist'
$out = Join-Path $root 'dist'

if (-not (Test-Path $SevenZip)) { throw "找不到 7z.exe：$SevenZip" }
if (-not (Test-Path $SfxModule)) { throw "找不到 7z.sfx：$SfxModule" }
if (-not $RuntimeDir) {
    $RuntimeDir = Join-Path $root 'runtime'
}
if (-not (Test-Path (Join-Path $RuntimeDir 'VFP6R.DLL'))) {
    throw "运行时目录里没有 VFP6R.DLL：$RuntimeDir"
}

New-Item -ItemType Directory -Force $dist | Out-Null
Copy-Item (Join-Path $root 'packaged\my game.exe') $dist -Force
Copy-Item (Join-Path $RuntimeDir 'VFP6R.DLL') $dist -Force
Copy-Item (Join-Path $RuntimeDir 'VFP6RCHS.DLL') $dist -Force
Copy-Item (Join-Path $RuntimeDir 'VFP6RENU.DLL') $dist -Force
if (Test-Path (Join-Path $root 'packaged\Snake_Launcher.exe')) {
    Copy-Item (Join-Path $root 'packaged\Snake_Launcher.exe') $dist -Force
}

$cfg = Join-Path $env:TEMP 'snake_sfx.txt'
[System.IO.File]::WriteAllText($cfg,
    ";!@Install@!UTF-8!`r`nTitle=`"贪吃蛇`"`r`nBeginPrompt=`"解压到当前文件夹并运行？`"`r`nRunProgram=`"Snake_Launcher.exe`"`r`n;!@InstallEnd@!`r`n",
    [System.Text.Encoding]::UTF8)

$archive = Join-Path $env:TEMP 'snake.7z'
if (Test-Path $archive) { Remove-Item $archive -Force }
& $SevenZip a -t7z $archive "$dist\*" | Out-Null

$target = Join-Path $out "Snake_Game-$Version.exe"
cmd /c copy /b "`"$SfxModule`"+`"$cfg`"+`"$archive`"" "`"$target`"" | Out-Null
Write-Host "完成：$target"