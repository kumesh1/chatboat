#!/bin/sh
# Custom start script with explicit polling configuration

export CHOKIDAR_USES_POLLING=true
export WATCHPACK_POLLING=true
export FAST_REFRESH=true
export WDS_SOCKET_HOST=localhost
export WDS_SOCKET_PORT=3000

# Start file watcher in background (for Docker Desktop Mac)
node watch.js &

# Start React dev server
exec npm start
