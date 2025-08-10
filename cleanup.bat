@echo off
REM MatchScope Cleanup Script for Windows
echo 🧹 Cleaning up MatchScope project...

REM Clean build artifacts
echo 📂 Cleaning build artifacts...
if exist "client\dist" (
    rmdir /s /q "client\dist"
    echo ✅ Removed client\dist
)

if exist "server\dist" (
    rmdir /s /q "server\dist"
    echo ✅ Removed server\dist
)

REM Clean node_modules (optional, uncomment if needed)
REM echo 📦 Cleaning node_modules...
REM if exist "node_modules" rmdir /s /q "node_modules"
REM if exist "client\node_modules" rmdir /s /q "client\node_modules"
REM if exist "server\node_modules" rmdir /s /q "server\node_modules"

REM Clean temporary files
echo 🗑️ Cleaning temporary files...
del /f /s /q *.tmp 2>nul
del /f /s /q *.log 2>nul
del /f /s /q *.bak 2>nul

REM Clean OS specific files
del /f /s /q Thumbs.db 2>nul
del /f /s /q .DS_Store 2>nul

echo ✅ Cleanup completed!
echo 🎯 Project is now clean and ready for development or deployment.
