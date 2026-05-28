# Hot Reload Fix Guide

## Issue: Changes not reflecting immediately in browser

## Solution Steps:

### 1. Rebuild Frontend Container

```bash
cd /Users/karthiku/chatboat
export PATH="/Applications/Docker.app/Contents/Resources/bin:$PATH"

# Stop containers
docker compose down

# Rebuild frontend with no cache
docker compose build --no-cache frontend

# Start containers
docker compose up -d
```

### 2. Check Frontend Logs

```bash
docker compose logs -f frontend
```

**What to look for:**
- ✅ "Compiled successfully!" when you save files
- ✅ "webpack compiled" messages
- ❌ Any errors about file watching
- ❌ "EACCES" or permission errors

### 3. Verify Environment Variables

```bash
docker compose exec frontend env | grep -i "CHOKIDAR\|WATCHPACK\|POLLING"
```

You should see:
- `CHOKIDAR_USES_POLLING=true`
- `WATCHPACK_POLLING=true`
- `FAST_REFRESH=true`

### 4. Test File Watching

1. Open `http://localhost:3000` in browser
2. Edit `frontend/src/App.js`
3. Save the file
4. Watch terminal logs - should see "Compiled successfully!"
5. Browser should update automatically

### 5. If Still Not Working - Alternative Solutions

#### Option A: Use Docker Desktop File Sharing Settings
1. Open Docker Desktop
2. Go to Settings → Resources → File Sharing
3. Make sure `/Users/karthiku/chatboat` is listed
4. If not, add it and restart Docker Desktop

#### Option B: Check Volume Mount
```bash
docker compose exec frontend ls -la /app/src/
```

Should show your files. If empty or wrong files, volume mounting is broken.

#### Option C: Manual Restart Script
Create a script that restarts frontend on file changes (using nodemon or similar)

#### Option D: Use bind mount with delegated consistency
Update docker-compose.yml volumes:
```yaml
volumes:
  - ./frontend:/app:delegated
  - /app/node_modules
```

### 6. Common Issues on Mac

**Issue:** File changes not detected
**Fix:** Ensure `CHOKIDAR_USES_POLLING=true` is set in:
- docker-compose.yml (environment section)
- frontend/.env file
- Dockerfile ENV
- package.json start script

**Issue:** Slow file watching
**Fix:** This is normal with polling. Consider using Docker Desktop's file sharing optimization.

**Issue:** Browser not updating
**Fix:** 
- Hard refresh once: Cmd+Shift+R
- Check browser console (F12) for WebSocket errors
- Verify React dev server is running (check logs)

## Debugging Commands

```bash
# Check if container sees file changes
docker compose exec frontend stat /app/src/App.js

# Check React dev server status
docker compose exec frontend ps aux | grep node

# View all environment variables
docker compose exec frontend env

# Check volume mount
docker compose exec frontend mount | grep /app
```

## Still Not Working?

Share the output of:
```bash
docker compose logs frontend --tail 100
```

This will help identify the specific issue.
