# Script PowerShell para subir cambios a GitHub
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "   Subir cambios a GitHub (ESFM)" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[ERROR] Git no está instalado o no se encuentra en el PATH." -ForegroundColor Red
    Write-Host "Por favor instala Git desde: https://git-scm.com/download/win" -ForegroundColor Yellow
    pause
    exit 1
}

if (-not (Test-Path ".git")) {
    Write-Host "[INFO] Inicializando repositorio Git local..." -ForegroundColor Yellow
    git init
    git branch -M main
    git remote add origin git@github.com:esfmcororo2026/ESFM.git
}

git add .
$msg = Read-Host "Mensaje del commit (Enter para usar 'Actualizacion')"
if ([string]::IsNullOrWhiteSpace($msg)) { $msg = "Actualizacion" }

git commit -m "$msg"

Write-Host "[INFO] Subiendo a GitHub..." -ForegroundColor Cyan
git push origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "[EXITO] Cambios subidos correctamente a GitHub." -ForegroundColor Green
} else {
    Write-Host "[ERROR] Hubo un problema al subir los cambios." -ForegroundColor Red
    Write-Host "Verifica la llave SSH (Deploy Key con escritura) en GitHub." -ForegroundColor Yellow
}
