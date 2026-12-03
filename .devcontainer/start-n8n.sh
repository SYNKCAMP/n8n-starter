#!/usr/bin/env bash
# Starts n8n in this Codespace. GitHub runs this script each time the Codespace starts.
# It doesn't import workflows and doesn't add any AI keys. You do both in n8n yourself.
set -euo pipefail

IMAGE="n8nio/n8n:3.4.3"
PORT=5678

echo "Step 1 of 3: waiting for Docker to start."
for _ in $(seq 1 60); do
  docker info >/dev/null 2>&1 && break
  sleep 2
done
if ! docker info >/dev/null 2>&1; then
  echo "Docker didn't start. Press F1, type Rebuild Container, and press Enter."
  exit 1
fi

# The address of n8n in your browser. In a Codespace, GitHub forwards port 5678 to an https address.
if [ -n "${CODESPACE_NAME:-}" ]; then
  BASE="https://${CODESPACE_NAME}-${PORT}.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"
else
  BASE="http://localhost:${PORT}/"
fi

if docker container inspect n8n >/dev/null 2>&1; then
  echo "Step 2 of 3: starting your n8n. Your workflows and tables are kept."
  docker start n8n >/dev/null
else
  echo "Step 2 of 3: downloading n8n ($IMAGE, about 2.2 GB). The first time takes 3 to 5 minutes."
  # Two settings make n8n work behind the Codespaces address:
  # 1. N8N_PUSH_BACKEND=sse: the Codespaces proxy rewrites the WebSocket Origin header to localhost:5678,
  #    so n8n refuses live updates and shows "Connection lost". Server-sent events send no Origin header.
  # 2. N8N_INSECURE_DISABLE_WEBHOOK_IFRAME_SANDBOX=true: n8n serves form pages in a sandbox with no origin.
  #    The browser then sends the form without your GitHub sign-in cookie, and the Codespaces proxy blocks it
  #    ("Problem submitting response"). Without the sandbox, the form sends the cookie and reaches n8n.
  #    The port stays private. The setting matters only for pages your own workflows serve.
  docker run -d --name n8n --restart unless-stopped -p "${PORT}:5678" \
    -e GENERIC_TIMEZONE="Asia/Kolkata" -e TZ="Asia/Kolkata" \
    -e N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true \
    -e WEBHOOK_URL="$BASE" -e N8N_EDITOR_BASE_URL="$BASE" -e N8N_PROXY_HOPS=1 \
    -e N8N_PUSH_BACKEND=sse -e N8N_INSECURE_DISABLE_WEBHOOK_IFRAME_SANDBOX=true \
    -v n8n_data:/home/node/.n8n "$IMAGE" >/dev/null
fi

echo "Step 3 of 3: waiting for n8n to answer."
for _ in $(seq 1 120); do
  if curl -sf "http://localhost:${PORT}/healthz" >/dev/null; then
    echo ""
    echo "n8n is ready: $BASE"
    echo "Open the PORTS tab and click the globe icon in the n8n row, or open the address above."
    exit 0
  fi
  sleep 3
done
echo "n8n didn't answer in 6 minutes. Type docker logs n8n in the terminal to see why."
exit 1
