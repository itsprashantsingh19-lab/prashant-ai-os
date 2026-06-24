# Mission Control Dashboard — Project Brief

## What we're building

A local Next.js dashboard (localhost:7777) that is the single pane of glass for a five-agent AI operating system: ARES (Research Brain), MINERVA (Meeting Prep), HERMES (Portfolio Advisor), MENTOR (Career Coach), and AEGIS (Security Overseer).

The dashboard must feel like a retro hacker ops centre — dark backgrounds, pixel-art agent sprites, monospace typography, colored room panels per agent, and a live ticker at the bottom.

## Agent Crew

| Agent | Role | Color | Model | Cadence |
|-------|------|-------|-------|---------|
| ARES | Research Brain | Purple #7c3aed | DeepSeek V4 Flash | 06:30 + 18:00 IST daily + on-demand |
| MINERVA | Meeting Prep | Teal #059669 | DeepSeek V4 | 24h before every calendar event |
| HERMES | Portfolio Advisor | Amber #d97706 | DeepSeek V4 | 09:00 + 16:00 IST daily |
| MENTOR | Career Coach | Coral #fb923c | DeepSeek V4 + Qwen Coder | Sunday 10:00 IST + on-demand |
| AEGIS | Security Overseer | Red #b91c1c | R1 8B local only | 23:00 IST daily + continuous |

## Screens (Priority Order)

1. **Visual Office** — 3x2 grid of pixel-art room panels with live agent status
2. **Tasks board** — Kanban: Backlog / In-Progress / Done
3. **Portfolio screen** — HERMES signals and holdings
4. **Projects screen** — MENTOR project tracker
5. **Calendar screen** — MINERVA meeting briefs
6. **Team screen** — Agent roster

## Tech Stack

- Next.js 14 (App Router)
- Tailwind CSS + custom pixel-art CSS
- Canvas API for pixel-art sprites
- Server-Sent Events (SSE) for live updates
- Filesystem as primary data source
- Port: localhost:7777

## Integrations

- Filesystem (~/.prashant_ai/)
- Google Calendar API (read-only)
- Telegram webhook for agent status updates
