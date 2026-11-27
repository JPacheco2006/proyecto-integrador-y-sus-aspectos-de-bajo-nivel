@echo off
title Estacion Terrena CANSAT
cd /d "%~dp0"

where py >nul 2>nul
if not errorlevel 1 (
  start "Servidor Estacion Terrena" py -3 -m http.server 8000
  goto :abrir
)

where python >nul 2>nul
if not errorlevel 1 (
  start "Servidor Estacion Terrena" python -m http.server 8000
  goto :abrir
)

echo.
echo No se encontro Python.
echo Instala Python 3 o ejecuta manualmente: npx serve
echo.
pause
exit /b 1

:abrir
timeout /t 2 >nul
start "" "http://localhost:8000/Estacion_Terrena.html"
echo.
echo Servidor iniciado en http://localhost:8000/Estacion_Terrena.html
echo Cierra la ventana negra "Servidor Estacion Terrena" para detenerlo.
echo.
pause
