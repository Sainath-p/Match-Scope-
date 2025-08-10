@echo off
REM MatchScope Deployment Script for Windows
echo 🚀 Starting MatchScope deployment...

REM Check if Docker is running
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running. Please start Docker and try again.
    exit /b 1
)

REM Build and start the application
echo 📦 Building Docker images...
docker-compose build

echo 🔄 Starting services...
docker-compose up -d

echo ⏳ Waiting for services to be healthy...
timeout /t 10 /nobreak >nul

REM Check if services are running
docker-compose ps | findstr "Up" >nul
if errorlevel 1 (
    echo ❌ Deployment failed. Checking logs...
    docker-compose logs
    exit /b 1
) else (
    echo ✅ MatchScope deployed successfully!
    echo 🌐 Application available at: http://localhost:8080
    echo 🔧 API available at: http://localhost:3001
    echo.
    echo 📊 Service status:
    docker-compose ps
)
