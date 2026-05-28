#!/bin/bash
# Complete setup to enable hot reload - run this once

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔧 Enabling Hot Reload for Docker Desktop"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Stop containers
echo "🛑 Stopping containers..."
docker compose down

# Make watch.js executable
chmod +x frontend/watch.js

# Rebuild frontend to install chokidar and new config
echo "🔨 Rebuilding frontend (installing chokidar for file watching)..."
docker compose build --no-cache frontend

# Start containers
echo "▶️  Starting containers..."
docker compose up -d

echo ""
echo "⏳ Waiting for React dev server (20 seconds)..."
sleep 20

echo ""
echo "📋 Frontend logs:"
docker compose logs frontend --tail 20

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Setup complete!"
echo ""
echo "🧪 TEST NOW:"
echo "   1. Open http://localhost:3000"
echo "   2. Edit frontend/src/App.js"
echo "   3. Save (Cmd+S)"
echo "   4. Browser should update automatically!"
echo ""
echo "📊 Monitor logs: docker compose logs -f frontend"
echo ""
echo "💡 If browser doesn't update:"
echo "   - Hard refresh once: Cmd+Shift+R"
echo "   - Then let hot reload take over"
