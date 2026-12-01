$ErrorActionPreference = "Stop"
$Root = "D:\VScodefiles\XYZW\xyzw_web_helper"
Set-Location $Root

if (-not (Test-Path "$Root\node_modules\vite\bin\vite.js")) {
    Write-Host "vite not found, installing dependencies..."
    pnpm install
}

Write-Host "Starting XYZW dev server on port 3000..."
& node "$Root\node_modules\vite\bin\vite.js" --host
