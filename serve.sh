#!/bin/bash
# PWA をローカルで起動して Tailscale Serve で公開する
#
# 使い方:
#   ./serve.sh          # localhost:3000 で起動 + tailscale serve
#   ./serve.sh --local  # localhost:3000 のみ（tailscale なし）

PORT="${PORT:-3000}"
DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Starting HTTP server on port ${PORT}..."
echo "Local:     http://localhost:${PORT}"

# Start Python HTTP server in background
cd "$DIR"
python3 -m http.server "$PORT" &
SERVER_PID=$!

if [ "$1" != "--local" ]; then
  echo ""
  echo "Setting up Tailscale Serve..."
  tailscale serve --bg "$PORT" 2>/dev/null && echo "Tailscale Serve: https://$(tailscale status --self --json 2>/dev/null | python3 -c 'import sys,json; print(json.load(sys.stdin)["Self"]["DNSName"].rstrip("."))')" || echo "Tailscale Serve setup failed (run manually: tailscale serve $PORT)"
  echo ""
  echo "スマホで上の URL にアクセス → 「ホーム画面に追加」で PWA インストール"
fi

echo ""
echo "Press Ctrl+C to stop"

trap "kill $SERVER_PID 2>/dev/null; tailscale serve --bg off 2>/dev/null; echo 'Stopped.'" EXIT
wait $SERVER_PID
