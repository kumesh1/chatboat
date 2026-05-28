#!/bin/bash
# Script to fully restart frontend container

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🛑 Stopping frontend container..."
docker compose stop frontend

echo "🗑️  Removing frontend container..."
docker compose rm -f frontend

echo "🔄 Restarting frontend container..."
docker compose up -d frontend

echo ""
echo "⏳ Waiting for frontend to start (10 seconds)..."
sleep 10

echo ""
echo "📋 Frontend logs (last 30 lines):"
docker compose logs frontend --tail 30

echo ""
echo "✅ Frontend restarted!"
echo "🌐 Check http://localhost:3000"
echo ""
echo "💡 If you still see old content:"
echo "   1. Hard refresh: Cmd+Shift+R (Mac) or Ctrl+Shift+R (Windows)"
echo "   2. Clear browser cache"
echo "   3. Try incognito/private window"
