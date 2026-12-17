#!/data/data/com.termux/files/usr/bin/bash
set -e
PORT="${PORT:-8080}"
termux-wake-lock 2>/dev/null || true
python app.py &
APP=$!
trap 'kill $APP 2>/dev/null; termux-wake-unlock 2>/dev/null || true' EXIT
sleep 2
echo
echo "Local: http://127.0.0.1:$PORT"
echo "Starting public tunnel..."
if command -v cloudflared >/dev/null 2>&1; then
  cloudflared tunnel --url "http://127.0.0.1:$PORT"
else
  echo "cloudflared missing, falling back to localhost.run"
  ssh -o StrictHostKeyChecking=no -R 80:localhost:$PORT nokey@localhost.run
fi
