#!/usr/bin/env bash
set -uo pipefail; P=0; F=0
p(){ echo "  ✓ $1"; P=$((P+1)); }
f(){ echo "  ✗ $1"; F=$((F+1)); }
echo "🪰 FlyClaw Tests"
D="/root/.openclaw/workspace/FlyClaw"
for x in Dockerfile fly.toml start.sh workspace-sync.py health-server.js keepalive.js .env.example README.md LICENSE; do [ -f "$D/$x" ] && p "$x" || f "$x"; done
bash -n "$D/start.sh" 2>/dev/null && p "start.sh syntax" || f "start.sh"
python3 -c "import ast;ast.parse(open('$D/workspace-sync.py').read())" 2>/dev/null && p "sync syntax" || f "sync"
node --check "$D/health-server.js" 2>/dev/null && p "health syntax" || f "health"
node --check "$D/keepalive.js" 2>/dev/null && p "keepalive syntax" || f "keepalive"
grep -q "auto_stop_machines" "$D/fly.toml" && p "fly.toml always-on" || f "fly.toml"
grep -q "LLM_API_KEY" "$D/.env.example" && p "env vars" || f "env vars"
echo "Results: $P passed, $F failed"
[ "$F" -eq 0 ] && echo "✅ All passed!" && exit 0
echo "❌ $F failed!" && exit 1
