@echo off
setlocal

if not exist ".venv" (
    echo Run setup.bat first.
    pause
    exit /b 1
)

:: Allow overriding the capture path via environment variable.
:: Set CAPTURE_BASE_PATH to the folder where your images are stored
:: (e.g. a mapped network drive: Z:\ecoready\captures).
:: If not set, the path in config\config.yaml is used.

echo Starting ECO Ready dashboard at http://localhost:8501
echo Press Ctrl+C to stop.
echo.

.venv\Scripts\streamlit run ui\app.py --server.port 8501 --server.headless true
