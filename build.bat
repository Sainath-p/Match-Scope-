@echo off
REM MatchScope Production Build and Check Script for Windows
echo 🏗️ Building MatchScope for production...

REM Check Node.js version
echo 📋 Checking Node.js version...
node --version
if errorlevel 1 (
    echo ❌ Node.js is not installed or not in PATH
    exit /b 1
)

REM Install dependencies
echo 📦 Installing dependencies...
call npm run setup
if errorlevel 1 (
    echo ❌ Failed to install dependencies
    exit /b 1
)

REM Run type checking
echo 🔍 Running type checks...
cd client
call npm run type-check
if errorlevel 1 (
    echo ❌ Client type check failed
    exit /b 1
)

cd ..\server
call npm run type-check
if errorlevel 1 (
    echo ❌ Server type check failed
    exit /b 1
)

cd ..

REM Build the application
echo 🏭 Building application...
call npm run build
if errorlevel 1 (
    echo ❌ Build failed
    exit /b 1
)

REM Check if build outputs exist
echo 🔍 Verifying build outputs...
if not exist "client\dist\index.html" (
    echo ❌ Client build output missing
    exit /b 1
)

if not exist "server\dist\index.js" (
    echo ❌ Server build output missing
    exit /b 1
)

echo ✅ Build completed successfully!
echo 📂 Client build: client\dist\
echo 📂 Server build: server\dist\
echo.
echo 🚀 Ready for deployment!
echo.
echo Next steps:
echo 1. Configure environment variables (see DEPLOYMENT.md)
echo 2. Run deploy.bat for Docker deployment, or
echo 3. Follow manual deployment steps in DEPLOYMENT.md
