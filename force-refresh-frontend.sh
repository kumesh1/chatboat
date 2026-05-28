#!/bin/bash
# Force refresh frontend - ensures file changes are picked up

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔄 Force refreshing frontend..."
echo ""

# Verify file is correct
echo "📄 Checking App.js content..."
if grep -q "MUI is working" frontend/src/App.js; then
    echo "✅ App.js has correct MUI code"
else
    echo "❌ App.js still has old code!"
    exit 1
fi

# Restart frontend container to ensure it picks up changes
echo ""
echo "🛑 Stopping frontend..."
docker compose stop frontend

echo "🔄 Starting frontend..."
docker compose up -d frontend

echo ""
echo "⏳ Waiting for React dev server to start (15 seconds)..."
sleep 15

echo ""
echo "📋 Checking frontend logs..."
docker compose logs frontend --tail 20

echo ""
echo "✅ Frontend refreshed!"
echo ""
echo "🌐 Now try:"
echo "   1. Open http://localhost:3000"
echo "   2. Hard refresh: Cmd+Shift+R (Mac) or Ctrl+Shift+R (Windows)"
echo "   3. Or open in incognito/private window"
echo ""
echo "💡 If still seeing old UI, check browser console (F12) for errors"
