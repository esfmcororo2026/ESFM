@echo off
chcp 65001 > nul
echo ==============================================
echo   Subir cambios a GitHub (ESFM)
echo ==============================================

where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Git no esta instalado o no se encuentra en el PATH.
    echo Por favor instala Git desde https://git-scm.com/download/win
    pause
    exit /b 1
)

if not exist ".git" (
    echo [INFO] Inicializando repositorio Git local...
    git init
    git branch -M main
    git remote add origin git@github.com:esfmcororo2026/ESFM.git
)

echo [INFO] Agregando archivos modificados...
git add .

set /p MSG="Ingresa el mensaje del commit (Enter para usar 'Actualizacion'): "
if "%MSG%"=="" set MSG=Actualizacion

git commit -m "%MSG%"

echo [INFO] Subiendo a GitHub...
git push origin main

if %errorlevel% equ 0 (
    echo [EXITO] Cambios subidos correctamente a GitHub.
) else (
    echo [ERROR] No se pudo subir. Verifica la llave SSH (Deploy Key) en GitHub.
)

pause
