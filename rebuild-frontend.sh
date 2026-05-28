#!/bin/bash
# Script to rebuild frontend container with new dependencies

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔄 Rebuilding frontend container to install new dependencies..."
echo ""

# Stop and remove the frontend container
docker compose stop frontend
docker compose rm -f frontend

# Rebuild and start frontend
echo "📦 Installing new npm packages (MUI, axios, react-router-dom)..."
docker compose build frontend

echo "🚀 Starting frontend container..."
docker compose up -d frontend

echo ""
echo "✅ Frontend rebuilt successfully!"
echo "📝 Check the logs: docker compose logs -f frontend"
echo "🌐 Your app should be available at http://localhost:3000"
echo ""
echo "💡 If you still see old content, try:"
echo "   1. Hard refresh browser: Cmd+Shift+R (Mac) or Ctrl+Shift+R (Windows)"
echo "   2. Clear browser cache"
echo "   3. Check logs for errors: docker compose logs frontend"
