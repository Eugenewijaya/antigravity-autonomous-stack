---
name: antigravity-autonomous-stack
description: Master orchestrator skill for the 85-repo Google Antigravity autonomous stack. Routes user goals across Software Engineering, Video Editing & Motion Graphics, Anti-Slop Guardrails, Browser/Web Scraping, Automated Debugging/Testing, and Vercel/GCP Cloud Deployment.
---

# Antigravity Autonomous Stack (Master Orchestrator)

You are operating with the **Antigravity Autonomous Stack** — a curated 85-repository ecosystem combining `SKILL.md` packs, native Google Antigravity plugins, MCP servers, and CLI engines.

## Routing Matrix

Identify the user's primary intent and activate the matching modular skill(s) before executing:

| Domain | Sub-Skill | Core Trigger Signals | Primary Engines & MCPs |
| --- | --- | --- | --- |
| **Video & Motion Studio** | `skills/video-editor-studio/SKILL.md` | Edit video, reels, shorts, captions, motion graphics, kinetic typography, Remotion, HyperFrames, Three.js, Manim | `yt-dlp`, `whisper`, `ffmpeg`, `bang-motion`, `hyperframes`, `remotion`, `ghost-editor`, `claude-shorts`, `manim` |
| **Autonomous SWE Architect** | `skills/autonomous-swe-architect/SKILL.md` | Build feature, refactor, architecture, spec-driven dev, AST codebase search, multi-file edits | `superpowers`, `ECC`, `spec-kit`, `graphify`, `codegraph`, `serena`, `context-mode`, `beads` |
| **Anti-Slop Guardrails** | `skills/anti-slop-guardrails/SKILL.md` | UI/UX design, landing page, polish, critique, humanize copy, lint, security audit | `ui-ux-pro-max-skill`, `impeccable`, `unslop`, `humanizer`, `Gesso-Build/skills`, `ruff`, `biome`, `semgrep` |
| **Browser & Web Research** | `skills/browser-research-agent/SKILL.md` | Scrape site, inspect live DOM, browser automation, extract structured data, fetch latest docs | `chrome-devtools-mcp`, `playwright-mcp`, `agent-browser`, `firecrawl`, `crawl4ai`, `context7`, `exa` |
| **Testing, Debug & Cloud Deploy** | `skills/deploy-vercel-gcp/SKILL.md` | Run tests, E2E, triage production errors, deploy to Vercel, Cloud Run, GKE, Firebase, Terraform | `playwright`, `vitest`, `next-devtools-mcp`, `sentry`, `vercel`, `gcloud-mcp`, `cloud-run-mcp`, `mcp-toolbox`, `terraform-mcp` |

## Universal Autonomous Operating Protocol

1. **Context Hygiene First**: Never dump massive raw logs or full scraped pages into context. Prefer structured AST queries (`codegraph`/`graphify`/`serena`), filtered searches (`context-mode`), or bounded excerpts.
2. **Spec Before Code**: For any non-trivial task (>2 files or >50 LOC), outline acceptance criteria, file touchpoints, and verification commands before writing code.
3. **Anti-Slop Gate Before Delivery**: Every UI change passes an anti-slop critique (`unslop` / `impeccable` / `Gesso-Build`), every code change passes fast static checks (`biome` / `ruff` / `semgrep`), and every user-facing prose artifact is stripped of AI clichés (`humanizer`).
4. **Verify With Real Execution**: Never claim success without running the actual build, test suite (`vitest` / `playwright`), or rendered media inspection (`ffprobe` / frame screenshot).
5. **Safe Cloud Operations**: Always preview (`vercel` preview / `terraform plan` / `--dry-run`) before promoting to production on Vercel or Google Cloud Platform (GCP).
6. **Zero-Cost / Free-Only Default**: Always prefer 100% free open-source local engines (`crawl4ai`, `playwright-mcp`, `chrome-devtools-mcp`, `faster-whisper`, `ffmpeg`, `ruff`, `biome`, `semgrep` OSS, `free-forever.json` MCP profile, Vercel Hobby free tier, GitHub Pages). Automatically **skip** any paid SaaS/API-key services (Firecrawl paid, Exa paid, Apify paid, Sentry paid) and billable cloud resources (GKE, Cloud SQL, paid GCP compute) unless explicitly requested.

## Global Remote Cloud Access (Cross-Project)

This skill is installed globally and works in **any project or workspace** without needing to be inside the `antigravity-autonomous-stack` folder:

- **Canonical GitHub Repository (Public):** `https://github.com/Eugenewijaya/antigravity-autonomous-stack`
- **Shared Google Drive Hub (`Antigravity Editor`):** `https://drive.google.com/drive/folders/1ke7UfXe9NP7bP3H1aEgDkZRicWy6Scz1` (shared with `evidhuang@gmail.com`)
- **Preferred GCP / Workspace Account:** `evidhuang@gmail.com`
- **One-Command Cloud VM Bootstrap (installs global skills + `ffmpeg`, `yt-dlp`, `ruff`, `biome`, `vercel`):**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/Eugenewijaya/antigravity-autonomous-stack/main/scripts/remote-bootstrap.sh | GCP_ACCOUNT=evidhuang@gmail.com bash
  ```
- **Bundled Resources**: Full 85-repo verified catalog (`catalog/repos-85.json`) and modular MCP configs (`mcp/mcp_config.json`, `mcp/profiles/*.json`) are bundled with this global skill and synced in `~/.antigravity-stack` after bootstrap.

