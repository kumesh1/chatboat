#!/bin/bash
# Fix hot reload - restart containers with proper configuration

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔧 Fixing hot reload configuration..."
echo ""

# Stop all containers
echo "🛑 Stopping all containers..."
docker compose down

# Remove frontend container to ensure clean rebuild
echo "🗑️  Removing frontend container..."
docker compose rm -f frontend

# Rebuild frontend with new config
echo "🔨 Rebuilding frontend container..."
docker compose build --no-cache frontend

# Start all services
echo "▶️  Starting all services..."
docker compose up -d

echo ""
echo "⏳ Waiting for services to start (15 seconds)..."
sleep 15

echo ""
echo "📋 Frontend logs (checking for file watching):"
docker compose logs frontend --tail 30 | grep -i "watch\|poll\|compil" || docker compose logs frontend --tail 30

echo ""
echo "✅ Containers restarted with hot reload enabled!"
echo ""
echo "🧪 Test it:"
echo "   1. Open http://localhost:3000 in your browser"
echo "   2. Edit frontend/src/App.js"
echo "   3. Save the file"
echo "   4. Watch the browser - it should update automatically!"
echo ""
echo "💡 If still not working:"
echo "   - Check logs: docker compose logs -f frontend"
echo "   - Try hard refresh once: Cmd+Shift+R"
echo "   - Make sure you're editing files in frontend/src/ directory"
