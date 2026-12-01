$ErrorActionPreference = "Stop"
Set-Location "D:\VScodefiles\XYZW\xyzw_web_helper"

$dist = Join-Path (Get-Location) "dist"
$src = Join-Path (Get-Location) "src"

$needBuild = $true
if (Test-Path $dist) {
    $distTime = (Get-Item $dist).LastWriteTime
    $newestSrc = Get-ChildItem -Path $src -Recurse -Include *.vue,*.js,*.ts,*.scss |
        Where-Object { $_.FullName -notlike "*\日常\*" } |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    $pkgTime = (Get-Item "package.json").LastWriteTime
    $newest = @($newestSrc.LastWriteTime, $pkgTime) | Sort-Object -Descending | Select-Object -First 1
    if ($newest -le $distTime) { $needBuild = $false }
}

if ($needBuild) {
    Write-Host "Source newer than dist, building..."
    pnpm build
    if ($LASTEXITCODE -ne 0) { throw "build failed" }
    Write-Host "Build done."
} else {
    Write-Host "dist is up to date, skipping build."
}

Write-Host "Starting production server on port 3000..."
& npx vite preview --port 3000 --host
