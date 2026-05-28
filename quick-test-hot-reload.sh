#!/bin/bash
# Quick test to see if hot reload is working

export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

cd "$(dirname "$0")"

echo "🧪 Hot Reload Test"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "This will monitor frontend logs for compilation messages."
echo "When you save a file, you should see 'Compiled successfully!'"
echo ""
echo "📝 Instructions:"
echo "   1. Keep this terminal open"
echo "   2. Open http://localhost:3000 in browser"
echo "   3. Edit frontend/src/App.js"
echo "   4. Save the file (Cmd+S)"
echo "   5. Watch this terminal for 'Compiled successfully!'"
echo ""
echo "Press Ctrl+C to stop monitoring"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Monitor logs
docker compose logs -f frontend | grep --line-buffered -i "compil\|error\|watch\|change"
