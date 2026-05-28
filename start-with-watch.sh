#!/bin/bash
# Start everything with hot reload enabled - USE THIS SCRIPT

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🚀 Starting Chatboat with Hot Reload"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if containers need rebuild
if [ ! -f "frontend/node_modules/.chokidar-installed" ]; then
    echo "🔨 First time setup - rebuilding frontend..."
    docker compose down
    docker compose build --no-cache frontend
    docker compose up -d
    touch frontend/node_modules/.chokidar-installed 2>/dev/null || true
else
    echo "▶️  Starting containers..."
    docker compose up -d
fi

echo ""
echo "⏳ Waiting for services to start (15 seconds)..."
sleep 15

echo ""
echo "📋 Frontend status:"
docker compose ps frontend

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Ready!"
echo ""
echo "🌐 Open: http://localhost:3000"
echo ""
echo "💡 Hot Reload is enabled:"
echo "   - Edit any file in frontend/src/"
echo "   - Save (Cmd+S)"
echo "   - Browser updates automatically!"
echo ""
echo "📊 Watch logs: docker compose logs -f frontend"
echo ""
echo "Press Ctrl+C to stop (or run: docker compose down)"

# Follow logs
docker compose logs -f frontend
