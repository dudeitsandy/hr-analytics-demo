# MrBeast HR Analytics - Full System (PowerShell)
# Runs the API and dashboard together

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "MrBeast HR Analytics - Full System" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if virtual environment exists
if (-not (Test-Path "venv\Scripts\python.exe")) {
    Write-Host "ERROR: Virtual environment not found!" -ForegroundColor Red
    Write-Host "Please run: python -m venv venv" -ForegroundColor Yellow
    Write-Host "Then run: venv\Scripts\pip install -r requirements.txt" -ForegroundColor Yellow
    Read-Host "Press Enter to continue"
    exit 1
}

# Set environment variables
$env:DEV_MODE = "true"
$env:DATABASE_URL = "postgresql://hr_user:hr_password@localhost:5432/mrbeast_hr"

Write-Host "Starting MrBeast HR Analytics System..." -ForegroundColor Green
Write-Host ""
Write-Host "Components:" -ForegroundColor White
Write-Host "- API Server: http://localhost:8000" -ForegroundColor Gray
Write-Host "- Dashboard: http://localhost:8501" -ForegroundColor Gray
Write-Host "- API Docs: http://localhost:8000/docs" -ForegroundColor Gray
Write-Host "- Health Check: http://localhost:8000/health" -ForegroundColor Gray
Write-Host ""

# Start API in background
Write-Host "Starting API Server..." -ForegroundColor Yellow
Start-Process -FilePath "venv\Scripts\python.exe" -ArgumentList "api\main.py" -WindowStyle Normal

# Wait a moment for API to start
Start-Sleep -Seconds 3

# Start Dashboard in background
Write-Host "Starting Dashboard..." -ForegroundColor Yellow
Start-Process -FilePath "venv\Scripts\python.exe" -ArgumentList "-m", "streamlit", "run", "visualizations\dashboard.py", "--server.port", "8501", "--server.address", "localhost" -WindowStyle Normal

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "System Started Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Your HR Analytics system is now running:" -ForegroundColor White
Write-Host ""
Write-Host "🌐 API Server: http://localhost:8000" -ForegroundColor Cyan
Write-Host "📊 Dashboard: http://localhost:8501" -ForegroundColor Cyan
Write-Host "📚 API Docs: http://localhost:8000/docs" -ForegroundColor Cyan
Write-Host "❤️ Health: http://localhost:8000/health" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to open the dashboard in your browser..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

# Open dashboard in default browser
Start-Process "http://localhost:8501"

Write-Host ""
Write-Host "Dashboard opened in browser!" -ForegroundColor Green
Write-Host ""
Write-Host "To stop the system, close the command windows or press Ctrl+C" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit" 