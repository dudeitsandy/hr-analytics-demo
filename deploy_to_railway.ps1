# MrBeast HRIS Analytics - Railway Deployment Script
# Run this script to deploy your app to Railway

Write-Host "🚀 Deploying MrBeast HRIS Analytics to Railway..." -ForegroundColor Green

# Check if Railway CLI is installed
try {
    $railwayVersion = railway --version
    Write-Host "✅ Railway CLI found: $railwayVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Railway CLI not found. Installing..." -ForegroundColor Yellow
    npm install -g @railway/cli
}

# Login to Railway (if not already logged in)
Write-Host "🔐 Checking Railway login status..." -ForegroundColor Yellow
try {
    railway whoami
    Write-Host "✅ Already logged in to Railway" -ForegroundColor Green
} catch {
    Write-Host "🔐 Please login to Railway..." -ForegroundColor Yellow
    railway login
}

# Initialize Railway project (if not already initialized)
if (-not (Test-Path ".railway")) {
    Write-Host "📁 Initializing Railway project..." -ForegroundColor Yellow
    railway init
} else {
    Write-Host "✅ Railway project already initialized" -ForegroundColor Green
}

# Set environment variables
Write-Host "🔧 Setting environment variables..." -ForegroundColor Yellow
Write-Host "⚠️  Make sure to set your DATABASE_URL in Railway dashboard or via CLI" -ForegroundColor Red
Write-Host "   Example: railway variables set DATABASE_URL='postgresql://user:pass@host:port/db'" -ForegroundColor Cyan

# Deploy the application
Write-Host "🚀 Deploying to Railway..." -ForegroundColor Yellow
railway up

Write-Host "✅ Deployment complete!" -ForegroundColor Green
Write-Host "🌐 Your app should be available at the URL provided by Railway" -ForegroundColor Cyan
Write-Host "📊 Check the Railway dashboard for deployment status and logs" -ForegroundColor Cyan 