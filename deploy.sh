#!/bin/bash

# MatchScope Deployment Script
set -e

echo "🚀 Starting MatchScope deployment..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Build and start the application
echo "📦 Building Docker images..."
docker-compose build

echo "🔄 Starting services..."
docker-compose up -d

echo "⏳ Waiting for services to be healthy..."
sleep 10

# Check if services are running
if docker-compose ps | grep -q "Up"; then
    echo "✅ MatchScope deployed successfully!"
    echo "🌐 Application available at: http://localhost:8080"
    echo "🔧 API available at: http://localhost:3001"
    echo ""
    echo "📊 Service status:"
    docker-compose ps
else
    echo "❌ Deployment failed. Checking logs..."
    docker-compose logs
    exit 1
fi
