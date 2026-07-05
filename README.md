# 🦞 Prashant AI OS

A personal AI agent orchestration system powered by OpenClaw. Runs on a local laptop with cloud-hosted LLMs (NVIDIA DeepSeek V4), accessible via Telegram.

## Architecture

```
Telegram ←→ OpenClaw Gateway ←→ NVIDIA DeepSeek V4 API
                ↓
         ARES (Research Agent)
         - AI & Finance research
         - Morning/evening digests
         - Deep dive PDF reports
```

## Getting Started

### Prerequisites
- Node.js 22+ (recommended: Node 24)
- NVIDIA API key (or OpenAI-compatible API key)
- Telegram bot token (from @BotFather)

### Installation

```bash
# Clone the repo
git clone <your-repo-url>
cd prashant-ai-os

# Install OpenClaw
npm install -g openclaw@latest

# Initialize workspace
openclaw setup

# Copy and configure settings
copy config\openclaw.template.json %USERPROFILE%\.openclaw\openclaw.json
# Edit openclaw.json with your API keys

# Start the gateway
openclaw daemon install
openclaw daemon start

# Add Telegram channel
openclaw channels add --channel telegram --token YOUR_BOT_TOKEN
```

### Configuration

1. Copy `config/openclaw.template.json` to `~/.openclaw/openclaw.json`
2. Fill in your:
   - `YOUR_PROVIDER/YOUR_MODEL` — e.g. `nvidia/deepseek-ai/deepseek-v4-flash`
   - `REPLACE_WITH_YOUR_NVIDIA_API_KEY` — from build.nvidia.com
   - `REPLACE_WITH_YOUR_TELEGRAM_BOT_TOKEN` — from @BotFather
   - `YOUR_TELEGRAM_USER_ID` — your Telegram numeric ID

### Agent Files

The agent personality and instructions are in the `config/` folder:
- `SOUL.md` — Persona, tone, boundaries
- `AGENTS.md` — Operating instructions, output modes, cron schedule
- `IDENTITY.md` — Agent name, vibe, emoji
- `USER.template.md` — Template for user profile

## Agent Crew

| Agent | Role | Status |
|-------|------|--------|
| ARES | Research Brain — AI & Finance news, deep dives | ✅ Live |
| MINERVA | Meeting Prep — Calendar briefs 24h before | 📋 Planned |
| HERMES | Portfolio Advisor — Stock signals | 📋 Planned |
| MENTOR | Career Coach — Project suggestions | 📋 Planned |
| AEGIS | Security Overseer — Audit & monitoring | 📋 Planned |

## Directory Structure
<img width="842" height="685" alt="Screenshot 2026-07-05 at 9 43 05 PM" src="https://github.com/user-attachments/assets/895aac18-2834-42d9-9df4-8dfcf8bd141e" />


```
~/.prashant_ai/
├── logs/              # Agent activity logs
├── memory/            # Daily logs and long-term memory
├── outputs/           # Generated PDFs
└── tokens/            # OAuth tokens
```

## Security

- API keys stored in `openclaw.json` (not committed to git)
- `.gitignore` blocks all credential files
- Sensitive research uses local models only
- Telegram bot restricted to owner ID

## License

MIT
