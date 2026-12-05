@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title FisioAgenda - arranque
cd /d "%~dp0"

echo.
echo  ============================================
echo   FisioAgenda - Fisiokinesis (arranque local)
echo  ============================================
echo.

rem ---------- 1. Herramientas ----------
where php >nul 2>nul || (
  echo [X] No se encontro PHP. Instale PHP 8.4+ ^(ver README, seccion Windows^) y vuelva a abrir esta ventana.
  goto :fin
)
where composer >nul 2>nul || (
  echo [X] No se encontro Composer. Instale Composer ^(ver README, seccion Windows^).
  goto :fin
)
set "HAY_FLUTTER=1"
where flutter >nul 2>nul || set "HAY_FLUTTER=0"
echo [OK] PHP y Composer encontrados.

rem ---------- 2. Backend: dependencias, .env y base de datos ----------
pushd Backend
if not exist vendor (
  echo [..] Instalando dependencias de PHP ^(solo la primera vez^)...
  call composer install --no-interaction || goto :error
)
if not exist .env (
  echo [..] Creando Backend\.env desde .env.example...
  copy /y .env.example .env >nul
  php artisan key:generate --force || goto :error
)
attrib -R bootstrap\cache /S /D >nul 2>nul
attrib -R storage /S /D >nul 2>nul
if not exist database\database.sqlite (
  echo [..] Creando la base de datos con datos de demostracion...
  type nul > database\database.sqlite
  php artisan migrate --seed --force || goto :error
) else (
  php artisan migrate --force >nul || goto :error
)
php artisan config:clear >nul
popd

rem ---------- 3. Frontend: compilar la web si no existe ----------
if not exist Frontend\build\web\index.html (
  if "!HAY_FLUTTER!"=="1" (
    echo [..] Compilando la app web ^(tarda 1-2 minutos la primera vez^)...
    pushd Frontend
    call flutter pub get || goto :error
    call flutter build web --release || goto :error
    popd
  ) else (
    echo [X] Falta Frontend\build\web y no se encontro Flutter para compilarla.
    echo     Instale Flutter ^(ver README^) o copie la carpeta build\web de un companero.
    goto :fin
  )
)

rem ---------- 4. Levantar los 4 servicios en ventanas separadas ----------
echo [..] Levantando servicios...
start "FisioAgenda - API :8000"        cmd /k php Backend\artisan serve --host=0.0.0.0 --port=8000
start "FisioAgenda - Tiempo real :8080" cmd /k php Backend\artisan reverb:start --host=0.0.0.0 --port=8080
start "FisioAgenda - Recordatorios"    cmd /k php Backend\artisan schedule:work
start "FisioAgenda - App :5555"        cmd /k php -S 0.0.0.0:5555 -t Frontend\build\web

rem IP de la red local (para abrirla desde el celular)
set "IP="
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do if not defined IP set "IP=%%a"
set "IP=!IP: =!"

timeout /t 3 >nul
start "" http://localhost:5555

echo.
echo  Listo. Deje abiertas las 4 ventanas negras mientras use el sistema.
echo.
echo   En esta PC:         http://localhost:5555
if defined IP echo   Otros dispositivos: http://!IP!:5555   ^(misma red Wi-Fi^)
echo.
echo   Cuentas demo: admin@ / recepcion@ / ana@ / carlos@ / sofia@ / paciente@  fisioagenda.test
echo   Contrasena:   password
echo.
echo   Para detener todo: cierre las 4 ventanas.
goto :fin

:error
echo.
echo [X] Algo fallo en el paso anterior. Revise el mensaje de arriba.

:fin
echo.
pause
