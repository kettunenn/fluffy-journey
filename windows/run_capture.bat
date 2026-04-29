@echo off
setlocal

if not exist ".venv" (
    echo Run setup.bat first.
    pause
    exit /b 1
)

:: CAPTURE_BASE_PATH — where images are saved.
:: The default in config\config.yaml is a Linux path (/data/ecoready/captures).
:: Set this to a local or network path when running on Windows, e.g.:
::   set CAPTURE_BASE_PATH=C:\ecoready\captures
::   set CAPTURE_BASE_PATH=Z:\ecoready\captures
if not defined CAPTURE_BASE_PATH (
    echo WARNING: CAPTURE_BASE_PATH is not set.
    echo Using the path from config\config.yaml — edit it if the default is wrong.
    echo.
)

echo Starting ECO Ready capture service. Press Ctrl+C to stop.
echo.

.venv\Scripts\python -m capture.service
