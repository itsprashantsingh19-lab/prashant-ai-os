# Personal AI Operating System
## System Design & Build Bible
*Version 1.0 — June 2026*

---

## 0. Hardware Context

| Component | Spec | Implication |
|-----------|------|-------------|
| CPU | Intel i5-13500H | 12 cores, capable of running 2-3 Ollama instances in parallel |
| RAM | 16 GB | Enough for R1 8B quantized (Q4 ~5 GB) + orchestrator overhead |
| GPU | None (integrated) | No local image generation — use API |
| Role | Daily driver, NOT dedicated | Run agents as background daemons; avoid heavy inference during your work sessions |

**Critical constraint:** This is your daily machine. The system must be lightweight enough to idle in the background without throttling your work. Heavy inference goes to cloud APIs. Local models run only for lightweight, scheduled, or privacy-sensitive tasks.

---

## 1. Brain Tier (LLM Layer)

Uses OpenClaw runtime with NVIDIA-hosted DeepSeek V4 Flash as primary model. Models are configured in `openclaw.json` under `models.providers`.

### 1.1 DeepSeek V4 Flash — NVIDIA Hosted (Primary)
**Use for:** Deep research, market analysis, news synthesis, multi-step agent tasks.

### 1.2 DeepSeek V4 Pro — NVIDIA Hosted (Fallback)
**Use for:** Complex reasoning tasks needing deeper chain-of-thought.

---

## 2. Agent Roster

Each agent has a fixed identity, a defined scope, a single LLM assignment, and a communication personality. Scope constraints are the primary hallucination prevention mechanism — agents refuse tasks outside their brief.

### Agent 1: ARES — Research Brain
*"I find signal in noise. Finance and AI are my territories."*

**Scope:** Monitor AI and finance news, conduct deep-dive research on demand.

**Model:** DeepSeek V4 Flash

**Cadence:**
- 06:30 IST daily — Morning AI + Finance digest (BRIEF format, to Telegram)
- 18:00 IST daily — Evening market close summary (BRIEF, to Telegram)
- On-demand — Deep dive on any topic (DEEP DIVE, to PDF + Telegram)

**Data sources:** Web search (DuckDuckGo), ArXiv RSS, Yahoo Finance

### Agent 2: MINERVA — Meeting Prep (Planned)
### Agent 3: HERMES — Portfolio Advisor (Planned)
### Agent 4: MENTOR — Career Coach (Planned)
### Agent 5: AEGIS — Security Overseer (Planned)

---

## 3. Build Order

| Phase | What to build | Done when... |
|-------|--------------|--------------|
| **1** | OpenClaw Gateway + Telegram bot + ARES agent | Bot responds to messages with research |
| **2** | ARES quick digest (morning news) | Bot sends morning news via Telegram |
| **3** | Research-to-PDF skill | Bot delivers a PDF study guide on demand |
| **4** | MINERVA + Google Calendar | Bot sends meeting briefs 24h before meetings |
| **5** | HERMES + yfinance | Bot sends portfolio signals at market open/close |
| **6** | MENTOR + career profile | Bot suggests projects on Sunday prompts |
| **7** | AEGIS security overlay | Nightly audit reports in Telegram |
| **8** | Mission Control dashboard | localhost:7777 shows live agent status |
| **9** | Discord adapter | Same agents, second communication channel |

---

## 4. Directory Structure

```
~/.prashant_ai/
├── logs/              # Agent activity logs
├── memory/            # Daily logs and long-term memory
├── outputs/           # Generated PDFs
└── tokens/            # OAuth tokens
```
