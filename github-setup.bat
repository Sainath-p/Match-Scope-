@echo off
REM GitHub Setup Helper Script for Windows
echo 🚀 Setting up MatchScope for GitHub deployment...

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Git is not installed. Please install Git first.
    echo 📥 Download from: https://git-scm.com/download/windows
    pause
    exit /b 1
)

echo ✅ Git is available

REM Check if this is already a git repository
if exist ".git" (
    echo ✅ Git repository already initialized
) else (
    echo 📂 Initializing Git repository...
    git init
    git branch -M main
)

REM Add all files
echo 📦 Adding files to Git...
git add .

REM Create initial commit
echo 💾 Creating initial commit...
git commit -m "🚀 Initial commit - MatchScope compatibility app ready for deployment"

echo.
echo ✅ Git setup completed!
echo.
echo 🌐 Next steps:
echo 1. Create a new repository on GitHub.com
echo 2. Copy the repository URL (e.g., https://github.com/yourusername/matchscope.git)
echo 3. Run this command (replace with your URL):
echo    git remote add origin https://github.com/yourusername/matchscope.git
echo 4. Push to GitHub:
echo    git push -u origin main
echo.
echo 📖 For deployment instructions, see GITHUB-DEPLOYMENT.md
echo.
pause
