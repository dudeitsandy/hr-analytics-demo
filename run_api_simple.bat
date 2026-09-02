@echo off
echo Starting MrBeast HR Analytics API (Simple Mode)...
echo.

REM Check if virtual environment exists
if not exist "venv\Scripts\python.exe" (
    echo ERROR: Virtual environment not found!
    echo Please run: python -m venv venv
    echo Then run: venv\Scripts\pip install -r requirements.txt
    pause
    exit /b 1
)

REM Set environment variables for simple mode
set DEV_MODE=true
set DATABASE_URL=postgresql://dummy:dummy@localhost:5432/dummy

REM Start the API
echo Starting API on http://localhost:8000
echo API Documentation: http://localhost:8000/docs
echo Health Check: http://localhost:8000/health
echo.
echo Note: Running in DEV_MODE - no database required
echo.
venv\Scripts\python.exe api\main.py

pause 