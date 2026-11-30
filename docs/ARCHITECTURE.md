# Architecture — Antigravity Autonomous Stack

```mermaid
flowchart TD
    User["User Goal / Prompt"] --> IDE["Google Antigravity IDE + Native Plugins"]
    IDE --> Orchestrator["Master SKILL.md Orchestrator"]

    Orchestrator --> P1["Video Editor Studio (18 repos)"]
    Orchestrator --> P2["SWE Architect & AST Graph (17 repos)"]
    Orchestrator --> P3["Anti-Slop & Security Gate (12 repos)"]
    Orchestrator --> P4["Browser & Web Scraping (12 repos)"]
    Orchestrator --> P5["QA, Debugging & Cloud Deploy (15 repos)"]

    IDE -.-> Native["Antigravity Native Layer (11 repos): agy-fast, cockpit, context-viewer, stitch-skills"]

    P1 --> Out1["index.html / MP4 / Reels / Shorts"]
    P2 --> P3
    P3 --> P4
    P4 --> P5
    P5 --> Out2["Vercel Production + GCP Cloud Run / GKE / Firebase"]
```

## Context Budget Discipline (Why Profiles Matter)

Loading 19 MCP servers simultaneously floods an agent's system prompt with hundreds of JSON tool schemas, degrading reasoning and burning token quotas.

Instead, pair **`INK-Q/agy-fast`** + **`mksglu/context-mode`** with modular profiles in `mcp/profiles/`:
- **Daily coding**: `minimal-swe.json` (5 servers: `context7`, `serena`, `codegraph`, `context-mode`, `sequential-thinking`)
- **UI & scraping sprint**: `browser-qa.json` (5 servers: `chrome-devtools`, `playwright`, `next-devtools`, `firecrawl`, `exa`)
- **Release & infrastructure**: `cloud-vercel-gcp.json` (7 servers: `gcloud`, `cloud-run`, `gke`, `gcp-mcp-toolbox`, `terraform`, `github`, `sentry`)
- **Security audit**: `security-guardrails.json` (3 servers: `semgrep`, `context7`, `github`)

## Four Artifact Layers in the 85-Repo Stack

1. **`SKILL.md` Behavioral Packs** — Markdown playbooks injected on demand when matching intent triggers (near-zero idle token cost).
2. **Native Antigravity Plugins & SDKs** — IDE extensions, quota monitors, context dashboards, MCP accelerators, and Python SDKs.
3. **MCP Servers** — Structured real-time tool protocols for LSP editing, Chrome DevTools, Playwright, Semgrep, GitHub, Sentry, and GCP.
4. **CLI Engines** — Deterministic local binaries (`ffmpeg`, `yt-dlp`, `whisper`, `remotion`, `manim`, `ruff`, `biome`, `playwright`, `vitest`, `vercel`, `firebase`) invoked cleanly by the agent shell.
