# Docker Desktop Hot Reload Fix for Mac

## Docker Desktop Settings Check

1. **Open Docker Desktop**
2. **Go to Settings** (gear icon)
3. **Resources → File Sharing**
   - Make sure `/Users/karthiku/chatboat` is listed
   - If not, click "+" and add it
   - Click "Apply & Restart"

4. **Settings → General**
   - Make sure "Use Docker Compose V2" is enabled
   - Make sure "Use new Virtualization framework" is enabled (if available)

## Current Status

✅ React compiled successfully
✅ Dev server running
❓ Hot reload may not be working

## Test Hot Reload Now

1. **Open terminal and watch logs:**
   ```bash
   docker compose logs -f frontend
   ```

2. **Edit `frontend/src/App.js`** - change something
3. **Save the file**
4. **Watch terminal** - do you see "Compiled successfully!" again?

### If you see "Compiled successfully!" but browser doesn't update:
- This is a browser/HMR issue
- Try hard refresh: Cmd+Shift+R
- Check browser console (F12) for WebSocket errors

### If you DON'T see "Compiled successfully!":
- File watching isn't working
- See solutions below

## Solution 1: Verify File Watching is Working

Run this to test if container sees file changes:

```bash
# In one terminal, watch the file modification time
watch -n 1 'stat -f "%Sm" frontend/src/App.js'

# In another terminal, check container sees it
docker compose exec frontend stat /app/src/App.js

# Edit and save App.js, then check if times match
```

## Solution 2: Use Docker Desktop's File Sharing Optimization

1. Docker Desktop → Settings → Resources → File Sharing
2. Make sure "Use gRPC FUSE for file sharing" is enabled (if available)
3. Restart Docker Desktop

## Solution 3: Alternative - Use Bind Mount with Cached Consistency

If delegated doesn't work, try `cached`:

Update docker-compose.yml:
```yaml
volumes:
  - ./frontend:/app:cached
  - /app/node_modules
```

## Solution 4: Manual Refresh Workflow

If hot reload still doesn't work, use this workflow:
1. Edit files
2. Save
3. Quick refresh: Cmd+R (not hard refresh)
4. React should recompile and update

## Solution 5: Check WebSocket Connection

1. Open browser: http://localhost:3000
2. Open DevTools (F12) → Network tab
3. Filter by "WS" (WebSocket)
4. Should see connection to `ws://localhost:3000`
5. If connection fails, HMR won't work

## Debug Commands

```bash
# Check if environment variables are set
docker compose exec frontend env | grep POLLING

# Check file access
docker compose exec frontend ls -la /app/src/

# Check React process
docker compose exec frontend ps aux | grep node

# Monitor logs
docker compose logs -f frontend
```
