# 🪰🦞 FlyClaw

**Your always-on AI assistant on Fly.io — 3 free VMs, never sleeps.**

Run [OpenClaw](https://openclaw.ai) on **Fly.io Free Tier**. Deploy in minutes with `flyctl`.

[![Deploy to Fly.io](https://flyctl.com/deploy-button.svg)](https://fly.io/launch/flyclaw)

---

## ✨ Features
- 🪰 **Fly.io Free Tier**: 3 shared VMs × 256MB RAM, 160GB bandwidth/month
- ⚡ **Always-On**: `auto_stop_machines = false` — never sleeps
- 🤖 **Any LLM**: 40+ providers via OpenRouter
- 📱 **Multi-Channel**: Telegram, WhatsApp, Discord, Web Chat
- 💾 **Backup**: GitHub Gist + HuggingFace Datasets
- 📊 **Dashboard**: Real-time monitoring
- 🔐 **Auto HTTPS**: Fly.io handles SSL

## 🚀 Quick Start

```bash
# Install flyctl
curl -L https://fly.io/install.sh | sh

# Login
flyctl auth login

# Clone & deploy
git clone https://github.com/Atum246/FlyClaw.git
cd FlyClaw
flyctl launch

# Set secrets
flyctl secrets set LLM_API_KEY=sk-your-key
flyctl secrets set LLM_MODEL=anthropic/claude-sonnet-4-6
flyctl secrets set GATEWAY_TOKEN=your-password

# Deploy!
flyctl deploy
```

## 💬 Where Do I Chat?
```
👉 https://your-app.fly.dev
```
Open your Fly.io URL and start chatting! 💬⚡

## 📱 Channels
```bash
flyctl secrets set TELEGRAM_BOT_TOKEN=your-token
flyctl secrets set TELEGRAM_USER_ID=your-id
```

## 💾 Backup
```bash
flyctl secrets set GITHUB_GIST_TOKEN=ghp-your-token
```

## 🏗️ Architecture
```
FlyClaw/
├── fly.toml              # Fly.io config (auto-HTTPS, volumes, health checks)
├── Dockerfile            # Optimized for Fly.io
├── start.sh              # Setup wizard
├── workspace-sync.py     # Gist + HF backup
├── health-server.js      # Dashboard
├── keepalive.js          # Keep-alive
└── README.md
```

## 🐛 Troubleshooting
| Issue | Fix |
|-------|-----|
| OOM (256MB limit) | Upgrade to paid plan or use lighter model |
| Volume not persisting | `flyctl volumes list` — check flyclaw_data |
| SSL issues | Fly.io auto-handles — check `flyctl certs list` |

## 📄 License
MIT

---
**🪰🦞 FlyClaw — AI on Fly.io, for free.**
