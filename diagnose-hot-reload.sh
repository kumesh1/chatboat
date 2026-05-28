#!/bin/bash
# Comprehensive hot reload diagnostic script

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🔍 Hot Reload Diagnostic Tool"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if containers are running
echo "1️⃣ Checking container status..."
docker compose ps frontend
echo ""

# Check environment variables in container
echo "2️⃣ Checking environment variables..."
docker compose exec frontend env | grep -i "CHOKIDAR\|WATCHPACK\|POLLING\|FAST_REFRESH" || echo "❌ No polling variables found!"
echo ""

# Check if files are accessible in container
echo "3️⃣ Checking file access in container..."
docker compose exec frontend ls -la /app/src/App.js || echo "❌ File not found in container!"
echo ""

# Check file modification time
echo "4️⃣ Checking file modification time..."
echo "Host file:"
stat -f "%Sm" frontend/src/App.js 2>/dev/null || stat -c "%y" frontend/src/App.js 2>/dev/null
echo "Container file:"
docker compose exec frontend stat /app/src/App.js 2>/dev/null || echo "Cannot stat file"
echo ""

# Check React dev server process
echo "5️⃣ Checking React dev server..."
docker compose exec frontend ps aux | grep -i "react\|node\|npm" | head -5
echo ""

# Check recent logs for compilation
echo "6️⃣ Recent compilation logs (last 30 lines)..."
docker compose logs frontend --tail 30 | grep -i "compil\|watch\|change\|error" || echo "No compilation messages found"
echo ""

# Check volume mount
echo "7️⃣ Checking volume mount..."
docker compose exec frontend mount | grep "/app" || echo "Volume mount not found"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📋 Full frontend logs (last 50 lines):"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
docker compose logs frontend --tail 50
