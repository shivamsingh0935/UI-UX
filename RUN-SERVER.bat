@echo off
title DEVANG Dashboard Server
REM Always run from the folder this file is in (the one with server.py)
cd /d "%~dp0"

echo.
echo === DEVANG Dashboard Server ===
echo Folder: %CD%
echo.

if not exist "server.py" (
  echo [ERROR] server.py is not in this folder.
  echo Put RUN-SERVER.bat in the same folder as server.py and run it again.
  goto end
)

REM Find Python: try "python", then the "py" launcher
set PY=
python --version >nul 2>&1 && set PY=python
if "%PY%"=="" ( py --version >nul 2>&1 && set PY=py )
if "%PY%"=="" (
  echo [ERROR] Python is not installed, or not on PATH.
  echo Install it from https://www.python.org/downloads/
  echo During install, tick "Add python.exe to PATH". Then run this file again.
  goto end
)
echo Using: %PY%
%PY% --version

REM Install Flask if it is missing
%PY% -c "import flask" >nul 2>&1
if errorlevel 1 (
  echo.
  echo Flask not found - installing it now...
  %PY% -m pip install flask
  if errorlevel 1 (
    echo [ERROR] Could not install Flask. Check your internet and run again.
    goto end
  )
)

echo.
echo Starting server... keep THIS window open while you use the dashboard.
echo Open:  http://localhost:8000
echo.
%PY% server.py

:end
echo.
echo Server stopped. If you see an error above, send a screenshot of this window.
pause
