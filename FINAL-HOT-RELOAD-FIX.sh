#!/bin/bash
# FINAL fix for hot reload - complete rebuild with all fixes

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔧 FINAL Hot Reload Fix"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "🛑 Stopping all containers..."
docker compose down

echo "🗑️  Removing all containers..."
docker compose rm -f

echo "🔨 Rebuilding frontend with NO CACHE..."
docker compose build --no-cache frontend

echo "▶️  Starting all services..."
docker compose up -d

echo ""
echo "⏳ Waiting for React dev server to start (25 seconds)..."
sleep 25

echo ""
echo "📋 Checking frontend status..."
docker compose ps frontend

echo ""
echo "🔍 Running diagnostics..."
./diagnose-hot-reload.sh

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Rebuild complete!"
echo ""
echo "🧪 TEST NOW:"
echo "   1. Open http://localhost:3000"
echo "   2. Edit frontend/src/App.js"
echo "   3. Save (Cmd+S)"
echo "   4. Watch this terminal for 'Compiled successfully!'"
echo ""
echo "📊 Monitor logs: docker compose logs -f frontend"
