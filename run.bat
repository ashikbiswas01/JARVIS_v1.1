@echo off
setlocal EnableExtensions
cd /d "%~dp0"

if not exist "main.py" (
    echo [ERROR] main.py not found in:
    echo         %~dp0
    echo         Folder nested hoye gese. Je folder-e main.py ache seta open kore ekhan theke run koro.
    pause
    exit /b 1
)
title PC Assistant v1.1 (Ashik Biswas)

echo.
echo ========================================
echo   Ashik's Project  v1.1
echo   PC Assistant
echo   Publisher: Ashik Biswas
echo ========================================
echo.

if not exist "venv\Scripts\python.exe" (
    echo [!] First run - starting full setup...
    echo.
    call "%~dp0setup.bat"
    exit /b %ERRORLEVEL%
)

if not exist ".env" (
    if exist ".env.example" copy ".env.example" ".env" >nul
)
if not exist "logs" mkdir logs
if not exist "data" mkdir data

echo Starting JARVIS...
echo Stop: Ctrl+C
echo.

"%~dp0venv\Scripts\python.exe" main.py
if errorlevel 1 (
    echo.
    echo [ERROR] Something went wrong. See logs\jarvis.log
    echo         Or run setup.bat again.
    pause
)
endlocal
