@echo off
setlocal

set "SITE_DIR=c:\Users\dejtu\.gemini\antigravity\scratch\devin-tucker-site"
cd /d "%SITE_DIR%"

set "PORT=8080"
set "SITE_URL=http://localhost:%PORT%/"
set "STUDIO_URL=http://localhost:%PORT%/copy-studio.html"

:: Locate Python
set "PY_EXE=C:\Python311\python.exe"
if not exist "%PY_EXE%" set "PY_EXE=python"

:: Locate Firefox
set "FF_EXE=C:\Program Files\Mozilla Firefox\firefox.exe"
if not exist "%FF_EXE%" set "FF_EXE=C:\Program Files (x86)\Mozilla Firefox\firefox.exe"
if not exist "%FF_EXE%" set "FF_EXE=%LOCALAPPDATA%\Mozilla Firefox\firefox.exe"

:: Check if port 8080 is already listening; if not, start server.py in the background
netstat -ano | findstr /R /C:":%PORT% .*LISTENING" >nul 2>&1
if errorlevel 1 (
    echo Starting Devin Tucker local server on port %PORT%...
    start "Devin Tucker Local Server (Port %PORT%)" /min "%PY_EXE%" "%SITE_DIR%\server.py" %PORT%
    timeout /t 1 /nobreak >nul
) else (
    echo Local server is already running on port %PORT%.
)

:: Open the website (and Copy Studio tab if requested with "studio") in Firefox
echo Opening %SITE_URL% in Firefox...
if exist "%FF_EXE%" (
    if /I "%~1"=="studio" (
        start "" "%FF_EXE%" "%SITE_URL%" "%STUDIO_URL%"
    ) else (
        start "" "%FF_EXE%" "%SITE_URL%"
    )
) else (
    start firefox "%SITE_URL%"
)

endlocal
