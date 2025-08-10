@echo off
REM MatchScope Health Check Script for Windows
echo 🏥 Running MatchScope health checks...

REM Check if Node.js is installed
echo 📋 Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed or not in PATH
    exit /b 1
) else (
    echo ✅ Node.js is available
)

REM Check if Docker is available
echo 🐳 Checking Docker...
docker --version >nul 2>&1
if errorlevel 1 (
    echo ⚠️ Docker is not available (optional for development)
) else (
    echo ✅ Docker is available
)

REM Check project structure
echo 📁 Checking project structure...
if not exist "package.json" (
    echo ❌ Missing package.json
    exit /b 1
) else (
    echo ✅ Root package.json found
)

if not exist "client\package.json" (
    echo ❌ Missing client/package.json
    exit /b 1
) else (
    echo ✅ Client package.json found
)

if not exist "server\package.json" (
    echo ❌ Missing server/package.json
    exit /b 1
) else (
    echo ✅ Server package.json found
)

REM Check environment files
echo 🔧 Checking environment configuration...
if not exist "server\.env.example" (
    echo ❌ Missing server/.env.example
    exit /b 1
) else (
    echo ✅ Server .env.example found
)

if not exist "client\.env.example" (
    echo ❌ Missing client/.env.example
    exit /b 1
) else (
    echo ✅ Client .env.example found
)

REM Check for dependencies
echo 📦 Checking dependencies...
if not exist "node_modules" (
    echo ⚠️ Root dependencies not installed (run 'npm run setup')
) else (
    echo ✅ Root dependencies installed
)

if not exist "client\node_modules" (
    echo ⚠️ Client dependencies not installed (run 'npm run setup')
) else (
    echo ✅ Client dependencies installed
)

if not exist "server\node_modules" (
    echo ⚠️ Server dependencies not installed (run 'npm run setup')
) else (
    echo ✅ Server dependencies installed
)

echo.
echo 🎯 Health check completed!
echo.
echo Available commands:
echo   npm run setup     - Install all dependencies
echo   npm run dev       - Start development servers
echo   build.bat         - Build for production
echo   deploy.bat        - Deploy with Docker
echo   cleanup.bat       - Clean temporary files
