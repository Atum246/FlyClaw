#!/usr/bin/env bash
set -euo pipefail
G='\033[0;32m'; Y='\033[1;33m'; R='\033[0;31m'; C='\033[0;36m'; B='\033[1m'; N='\033[0m'
echo -e "${C}${B}🪰🦞 FlyClaw Setup — Fly.io Edition${N}"
PLATFORM="flyio"
[ -n "${FLY_APP_NAME:-}" ] && PLATFORM="flyio" || PLATFORM="local"
export NEOCLAW_PLATFORM="$PLATFORM"

missing=0
[ -z "${LLM_API_KEY:-}" ] && echo -e "${R}Missing LLM_API_KEY${N}" && missing=1
[ -z "${LLM_MODEL:-}" ] && echo -e "${R}Missing LLM_MODEL${N}" && missing=1
[ -z "${GATEWAY_TOKEN:-}" ] && echo -e "${R}Missing GATEWAY_TOKEN${N}" && missing=1
[ "$missing" -eq 1 ] && exit 1
echo -e "${G}Secrets validated ✓${N}"

python3 /app/workspace-sync.py --restore 2>/dev/null || true

channels="{}"
[ -n "${TELEGRAM_BOT_TOKEN:-}" ] && channels="{\"telegram\":{\"token\":\"$TELEGRAM_BOT_TOKEN\",\"allowedUsers\":[${TELEGRAM_USER_ID:-}]}}"
[ "${WHATSAPP_ENABLED:-false}" = "true" ] && channels=$(echo "$channels" | python3 -c "import sys,json; c=json.load(sys.stdin); c['whatsapp']={'enabled':True}; print(json.dumps(c))" 2>/dev/null || echo "$channels")

cat > /root/.openclaw/openclaw.json <<EOF
{"gateway":{"port":7861,"token":"$GATEWAY_TOKEN"},"models":{"default":"$LLM_MODEL","apiKey":"$LLM_API_KEY"},"channels":$channels,"workspace":{"path":"/root/.openclaw/workspace"},"heartbeat":{"enabled":true,"intervalMinutes":30}}
EOF
echo -e "${G}Config generated ✓${N}"
[ -n "${WEBHOOK_URL:-}" ] && curl -s -X POST "$WEBHOOK_URL" -H "Content-Type: application/json" -d "{\"event\":\"flyclaw_restart\",\"model\":\"$LLM_MODEL\",\"ts\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"}" >/dev/null 2>&1 || true
echo -e "${G}${B}🪰🦞 FlyClaw ready!${N}"
