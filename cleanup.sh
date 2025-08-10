#!/bin/bash
# MatchScope Cleanup Script

echo "🧹 Cleaning up MatchScope project..."

# Clean build artifacts
echo "📂 Cleaning build artifacts..."
if [ -d "client/dist" ]; then
    rm -rf "client/dist"
    echo "✅ Removed client/dist"
fi

if [ -d "server/dist" ]; then
    rm -rf "server/dist"
    echo "✅ Removed server/dist"
fi

# Clean node_modules (optional, uncomment if needed)
# echo "📦 Cleaning node_modules..."
# rm -rf node_modules client/node_modules server/node_modules

# Clean temporary files
echo "🗑️ Cleaning temporary files..."
find . -name "*.tmp" -type f -delete 2>/dev/null || true
find . -name "*.log" -type f -delete 2>/dev/null || true
find . -name "*.bak" -type f -delete 2>/dev/null || true

# Clean OS specific files
find . -name "Thumbs.db" -type f -delete 2>/dev/null || true
find . -name ".DS_Store" -type f -delete 2>/dev/null || true

echo "✅ Cleanup completed!"
echo "🎯 Project is now clean and ready for development or deployment."
