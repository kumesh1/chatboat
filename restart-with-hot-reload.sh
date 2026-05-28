#!/bin/bash
# Complete restart with hot reload enabled

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔄 Restarting with Hot Reload Configuration..."
echo ""

# Stop all containers
echo "🛑 Stopping containers..."
docker compose down

# Remove frontend container
echo "🗑️  Removing frontend container..."
docker compose rm -f frontend

# Rebuild frontend with no cache to ensure all changes are picked up
echo "🔨 Rebuilding frontend (this may take a few minutes)..."
docker compose build --no-cache frontend

# Start all services
echo "▶️  Starting all services..."
docker compose up -d

echo ""
echo "⏳ Waiting for services to start (20 seconds)..."
sleep 20

echo ""
echo "📋 Frontend logs (last 40 lines):"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
docker compose logs frontend --tail 40
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "✅ Restart complete!"
echo ""
echo "🧪 Test Hot Reload:"
echo "   1. Open http://localhost:3000"
echo "   2. Edit frontend/src/App.js"
echo "   3. Save (Cmd+S)"
echo "   4. Watch terminal for 'Compiled successfully!'"
echo "   5. Browser should update automatically"
echo ""
echo "📊 Monitor logs in real-time:"
echo "   docker compose logs -f frontend"
echo ""
echo "🔍 If not working, check:"
echo "   1. docker compose exec frontend env | grep POLLING"
echo "   2. docker compose exec frontend ls -la /app/src/"
echo "   3. Share logs: docker compose logs frontend --tail 100"
