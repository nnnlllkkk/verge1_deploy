
$ErrorActionPreference = "Stop"

$mkcert = Get-Command mkcert -ErrorAction SilentlyContinue

if (-not $mkcert) {
    Write-Host "mkcert not found. Installing..." -ForegroundColor Yellow
    winget install FiloSottile.mkcert
    if ($LASTEXITCODE -ne 0) {
        throw "mkcert installation failed"
    }
}

$certDir = Join-Path $PSScriptRoot "certs"

New-Item -ItemType Directory -Force -Path $certDir | Out-Null

$certFile = Join-Path $certDir "verge.localhost.pem"
$keyFile = Join-Path $certDir "verge.localhost-key.pem"

mkcert -install

if ($LASTEXITCODE -ne 0) {
    throw "mkcert install failed"
}

mkcert -cert-file $certFile -key-file $keyFile localhost verge.localhost 127.0.0.1 ::1

if ($LASTEXITCODE -ne 0) {
    throw "Certificate generation failed"
}

Write-Host "Certificates successfully created!" -ForegroundColor Green

