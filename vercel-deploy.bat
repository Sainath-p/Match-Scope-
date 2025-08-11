@echo off
echo 🚀 Deploying MatchScope to Vercel...
echo.

echo 📦 Installing dependencies...
cd client
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install client dependencies
    pause
    exit /b 1
)

echo 🔨 Building client...
call npm run build
if %errorlevel% neq 0 (
    echo ❌ Failed to build client
    pause
    exit /b 1
)

cd..
cd server
echo 📦 Installing server dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install server dependencies
    pause
    exit /b 1
)

cd..
echo ✅ Build completed successfully!
echo.
echo 📤 Now commit and push your changes to trigger Vercel deployment:
echo.
echo   git add .
echo   git commit -m "Fix Vercel deployment configuration"
echo   git push
echo.
echo 🌐 Your app will be available at: https://your-project-name.vercel.app
echo.
pause
