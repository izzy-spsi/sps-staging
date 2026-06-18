#!/bin/bash
# SPS Staging — local server + tunnel
# Usage: ./start.sh [tailscale|ngrok]

MODE=${1:-ngrok}
PORT=3900

# Kill anything on the port
lsof -ti:$PORT | xargs kill -9 2>/dev/null

# Start the staging server in background
echo "🚀 Starting sps-staging on port $PORT..."
node server.js &
SERVER_PID=$!
sleep 1

if [ "$MODE" = "tailscale" ]; then
  TAILSCALE_IP=$(tailscale ip --4 2>/dev/null || echo "100.77.96.68")
  echo ""
  echo "✅ Staging live on Tailscale:"
  echo "   http://$TAILSCALE_IP:$PORT"
  echo ""
  echo "Press Ctrl+C to stop."
  wait $SERVER_PID

elif [ "$MODE" = "ngrok" ]; then
  echo "🌐 Opening ngrok tunnel..."
  # Trap Ctrl+C to kill both
  trap "kill $SERVER_PID 2>/dev/null; exit 0" INT
  ngrok http $PORT --log=stdout | grep -E "url=|Forwarding|started" &
  sleep 2
  # Get the public URL from ngrok API
  NGROK_URL=$(curl -s http://127.0.0.1:4040/api/tunnels 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['tunnels'][0]['public_url'])" 2>/dev/null)
  echo ""
  echo "✅ Staging live:"
  echo "   $NGROK_URL"
  echo "   ngrok dashboard: http://127.0.0.1:4040"
  echo ""
  echo "Press Ctrl+C to stop."
  wait $SERVER_PID

else
  echo "Usage: ./start.sh [tailscale|ngrok]"
  kill $SERVER_PID
fi
