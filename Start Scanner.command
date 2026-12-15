#!/bin/bash
# Double-click to open the Paper Scanner in Chrome. Close this window when you are done scanning.
cd "$(dirname "$0")"
PORT=8765
(sleep 1; open -a "Google Chrome" "http://localhost:$PORT/") &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
