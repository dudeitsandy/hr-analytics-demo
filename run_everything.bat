@echo off
echo ========================================
echo MrBeast HR Analytics - Full System
echo ========================================
echo.

REM Check if virtual environment exists
if not exist "venv\Scripts\python.exe" (
    echo ERROR: Virtual environment not found!
    echo Please run: python -m venv venv
    echo Then run: venv\Scripts\pip install -r requirements.txt
    pause
    exit /b 1
)

REM Set environment variables
set DEV_MODE=true
set DATABASE_URL=postgresql://hr_user:hr_password@localhost:5432/mrbeast_hr

echo Starting MrBeast HR Analytics System...
echo.
echo Components:
echo - API Server: http://localhost:8000
echo - Dashboard: http://localhost:8501
echo - API Docs: http://localhost:8000/docs
echo - Health Check: http://localhost:8000/health
echo.

REM Start API in background
echo Starting API Server...
start "MrBeast HR API" cmd /k "venv\Scripts\python.exe api\main.py"

REM Wait a moment for API to start
timeout /t 3 /nobreak >nul

REM Start Dashboard in background
echo Starting Dashboard...
start "MrBeast HR Dashboard" cmd /k "venv\Scripts\python.exe -m streamlit run visualizations\dashboard.py --server.port 8501 --server.address localhost"

echo.
echo ========================================
echo System Started Successfully!
echo ========================================
echo.
echo Your HR Analytics system is now running:
echo.
echo 🌐 API Server: http://localhost:8000
echo 📊 Dashboard: http://localhost:8501
echo 📚 API Docs: http://localhost:8000/docs
echo ❤️ Health: http://localhost:8000/health
echo.
echo Press any key to open the dashboard in your browser...
pause >nul

REM Open dashboard in default browser
start http://localhost:8501

echo.
echo Dashboard opened in browser!
echo.
echo To stop the system, close the command windows or press Ctrl+C
echo.
pause 