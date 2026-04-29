@echo off
setlocal

echo === ECO Ready — Windows Setup ===
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found. Install Python 3.11+ from https://python.org
    pause
    exit /b 1
)

:: Create virtual environment
if not exist ".venv" (
    echo Creating virtual environment...
    python -m venv .venv
)

:: Install dependencies
echo Installing dependencies...
.venv\Scripts\pip install --upgrade pip --quiet
.venv\Scripts\pip install -r requirements.txt --quiet

echo.
echo Setup complete.

:: Check ffmpeg (needed for Capture Now feature)
ffmpeg -version >nul 2>&1
if errorlevel 1 (
    echo.
    echo NOTE: ffmpeg not found. The "Capture Now" button in the UI will not work.
    echo Download ffmpeg from https://ffmpeg.org/download.html and add it to PATH.
)

echo.
pause
