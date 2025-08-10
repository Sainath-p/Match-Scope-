#!/bin/bash
# MatchScope Production Build and Check Script

set -e

echo "🏗️ Building MatchScope for production..."

# Check Node.js version
echo "📋 Checking Node.js version..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed or not in PATH"
    exit 1
fi
node --version

# Install dependencies
echo "📦 Installing dependencies..."
npm run setup

# Run type checking
echo "🔍 Running type checks..."
cd client
npm run type-check

cd ../server
npm run type-check

cd ..

# Build the application
echo "🏭 Building application..."
npm run build

# Check if build outputs exist
echo "🔍 Verifying build outputs..."
if [ ! -f "client/dist/index.html" ]; then
    echo "❌ Client build output missing"
    exit 1
fi

if [ ! -f "server/dist/index.js" ]; then
    echo "❌ Server build output missing"
    exit 1
fi

echo "✅ Build completed successfully!"
echo "📂 Client build: client/dist/"
echo "📂 Server build: server/dist/"
echo ""
echo "🚀 Ready for deployment!"
echo ""
echo "Next steps:"
echo "1. Configure environment variables (see DEPLOYMENT.md)"
echo "2. Run ./deploy.sh for Docker deployment, or"
echo "3. Follow manual deployment steps in DEPLOYMENT.md"
