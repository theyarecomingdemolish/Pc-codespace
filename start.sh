#!/bin/bash

echo "================================"
echo "Lightweight Linux Desktop"
echo "================================"
echo ""

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Start the container
echo "🚀 Starting Linux Desktop Environment..."
docker-compose up --build -d

# Wait for services to start
echo "⏳ Waiting for services to start (10-15 seconds)..."
sleep 10

# Check if port is accessible
if nc -z localhost 6080 2>/dev/null; then
    echo ""
    echo "✅ Desktop is ready!"
    echo ""
    echo "📺 Access your desktop:"
    echo ""
    echo "  RECOMMENDED: Use GitHub.dev URL"
    echo "  • Open Ports panel: Ctrl+Shift+\`"
    echo "  • Find 'noVNC Desktop (6080)'"
    echo "  • Click globe icon 🌐"
    echo "  • Share the link: https://<codespace>-6080.app.github.dev"
    echo ""
    echo "  OR use localhost (inside Codespace only):"
    echo "  • http://localhost:6080"
    echo ""
else
    echo "⚠️  Still starting up..."
    sleep 5
    echo "Try accessing at: http://localhost:6080"
    echo "Or check: docker-compose logs"
fi
