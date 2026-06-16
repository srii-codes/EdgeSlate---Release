@echo off
title EdgeSlate - First Time Setup
color 0A
cls

echo ============================================================
echo     EdgeSlate - AI Lesson Generator
echo     Setting up for first use. Please do not close this.
echo ============================================================
echo.

:: ── STEP 1: CHECK / INSTALL OLLAMA ──────────────────────────

where ollama >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Ollama is already installed. Skipping download.
    goto :check_model
)

echo [1/3] Ollama not found. Downloading installer...
echo       This is a one-time download of about 100 MB.
echo.

powershell -Command "Invoke-WebRequest -Uri 'https://ollama.com/download/OllamaSetup.exe' -OutFile '%TEMP%\OllamaSetup.exe' -UseBasicParsing"

if not exist "%TEMP%\OllamaSetup.exe" (
    echo.
    echo [ERROR] Download failed. Please check your internet connection
    echo         and run this file again.
    pause
    exit /b 1
)

echo [1/3] Installing Ollama silently...
"%TEMP%\OllamaSetup.exe" /S
del "%TEMP%\OllamaSetup.exe"
timeout /t 5 /nobreak >nul
echo [OK] Ollama installed successfully.

:: ── STEP 2: CHECK / DOWNLOAD AI MODEL ───────────────────────

:check_model
echo.
echo [2/3] Checking for AI model (phi3:mini)...

ollama list 2>nul | find "phi3" >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] AI model already downloaded. Skipping.
    goto :launch
)

echo.
echo [2/3] Downloading AI model - phi3:mini
echo       Size: approximately 2.2 GB
echo       This is a one-time download. Please wait.
echo       Do NOT close this window.
echo.

ollama pull phi3:mini

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Model download failed.
    echo         Please check your internet connection and try again.
    pause
    exit /b 1
)

echo [OK] AI model ready.

:: ── STEP 3: START OLLAMA AND LAUNCH APP ─────────────────────

:launch
echo.
echo [3/3] Starting AI service...
start "" /B ollama serve
timeout /t 4 /nobreak >nul
echo [OK] Service started.
echo.
echo ============================================================
echo     Opening EdgeSlate. Have a great class!
echo ============================================================
echo.

start "" "%~dp0EdgeSlate.exe"
timeout /t 3 /nobreak >nul
exit