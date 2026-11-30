# Antigravity Autonomous Stack — 85 Verified GitHub Repositories

> **Gabungan lengkap 85 repositori GitHub terverifikasi** (`SKILL.md`, plugin native Antigravity, MCP server, dan CLI engine) untuk mengubah **Google Antigravity IDE** menjadi agen otonom penuh: mulai dari *software engineering*, *video editing & motion graphics*, *anti-slop guardrails*, interaksi browser & *web scraping*, *automated debugging/testing*, hingga deployment otomatis ke **Vercel** dan **Google Cloud Platform (GCP)**.

- **Total Repositori Terverifikasi Live:** `85` unik (terverifikasi via GitHub API pada `2026-11-30`)
- **Akumulasi Stars Ekosistem:** `4,214,483+` stars
- **Live Interactive Catalog (GitHub Pages):** https://eugenewijaya.github.io/antigravity-autonomous-stack/
- **Termasuk Siap Pakai:** 6 modular `SKILL.md` orchestrators, 5 profil `mcp_config.json`, installer lintas-OS (`install.sh` & `install.ps1`), 1-baris cloud bootstrap (`remote-bootstrap.sh`), katalog `JSON`/`CSV`, dan **Interactive Catalog Builder** (`index.html`).

## Arsitektur Sistem

```mermaid
flowchart LR
    U["Prompt / Goal"] --> AG["Google Antigravity IDE + 11 Native Plugins"]
    AG --> M["Master SKILL.md Orchestrator"]
    M --> V["Video Editor Studio (18)"]
    M --> S["SWE Architect & AST Graph (17)"]
    M --> G["Anti-Slop & SAST Gate (12)"]
    M --> B["Browser & Scraping (12)"]
    M --> C["Testing, Debug & Vercel/GCP (15)"]
    V --> OUT1["HTML Motion / MP4 / Shorts"]
    S --> G --> B --> C --> OUT2["Vercel & GCP Production"]
```

## Quickstart Instalasi

### Remote Cloud Global (1 Baris — Bisa Dipakai di Semua Project Tanpa Masuk Folder Repo)
```bash
curl -fsSL https://raw.githubusercontent.com/Eugenewijaya/antigravity-autonomous-stack/main/scripts/remote-bootstrap.sh | GCP_ACCOUNT=evidhuang@gmail.com bash
```
Script ini idempoten & non-interaktif: menyinkronkan repo ke `~/.antigravity-stack`, memasang semua 6 `SKILL.md` ke `~/.gemini/antigravity/skills` dan `~/.agents/skills`, memasang CLI inti (`ffmpeg`, `yt-dlp`, `ruff`, `biome`, `vercel`), serta menyiapkan default akun `evidhuang@gmail.com`.

### Linux / macOS
```bash
git clone https://github.com/Eugenewijaya/antigravity-autonomous-stack.git
cd antigravity-autonomous-stack

# 1. Pasang semua 6 bundled SKILL.md ke ~/.gemini/antigravity/skills
./scripts/install.sh --profile all

# 2. Pasang profil Video Editor + clone upstream video SKILL.md repos
./scripts/install.sh --profile video --upstream

# 3. Merge profil MCP ringan secara aman (otomatis membuat backup .bak)
./scripts/install.sh --profile swe --merge-mcp minimal-swe
./scripts/install.sh --profile cloud --merge-mcp cloud-vercel-gcp
```

### Windows (PowerShell)
```powershell
git clone https://github.com/Eugenewijaya/antigravity-autonomous-stack.git
cd antigravity-autonomous-stack
.\scripts\install.ps1 -Profile all -MergeMcp minimal-swe
.\scripts\install.ps1 -Profile video -Upstream
```

## Struktur Repositori

```text
├── SKILL.md                         # Master orchestrator skill untuk Google Antigravity
├── skills/
│   ├── video-editor-studio/         # Orkestrator 18 repo video editing & motion graphics
│   ├── autonomous-swe-architect/    # Spec-driven dev, AST graph & context hygiene
│   ├── anti-slop-guardrails/        # UI/UX craft, humanizer prose, Biome, Ruff & Semgrep
│   ├── browser-research-agent/      # Chrome DevTools, Playwright, Firecrawl, Crawl4AI & Context7
│   └── deploy-vercel-gcp/           # Vitest, Playwright, Sentry, Vercel CLI & GCP MCP suite
├── mcp/
│   ├── mcp_config.json              # Master MCP config (19 verified MCP servers)
│   └── profiles/                    # Profil ringan: minimal-swe, browser-qa, cloud-vercel-gcp, security-guardrails
├── catalog/
│   ├── repos-85.json                # Metadata lengkap 85 repo (terverifikasi GitHub API)
│   └── repos-85.csv                 # Format spreadsheet siap impor ke Google Sheets
├── scripts/
│   ├── install.sh                   # Installer modular Linux/macOS (--dry-run, --upstream, --merge-mcp)
│   ├── install.ps1                  # Installer modular Windows PowerShell
│   └── verify-catalog.py            # Validator integritas 85 repo, MCP JSON & YAML frontmatter
├── docs/                            # ARCHITECTURE.md, VIDEO-PIPELINE-GUIDE.md, DEPLOYMENT-VERCEL-GCP.md
├── index.html                       # Interactive 85-Repo Explorer & Custom Config Builder
└── tests/                           # Automated test suite (pytest)
```

## Catatan Audit Verifikasi (Daftar Video Awal)

Semua 85 repositori di bawah ini **diverifikasi aktif (HTTP 200)** langsung melalui GitHub API. Dari daftar awal 16 tautan video editor:
- **13 repositori unik aktif** dipertahankan penuh (`bangtutorial/bang-motion`, `heygen-com/hyperframes`, `yt-dlp/yt-dlp`, `openai/whisper`, `ychoi-kr/claude-ffmpeg-skill`, `kurbaitaev/ghost-editor`, `AgriciDaniel/claude-shorts`, `CloudAI-X/threejs-skills`, `iart-ai/motion-skills`, `Barty-Bart/motion-graphics`, `mattypark/Motion-graphics-skill`, `LPengYang/MotionClone`, `zhuyansen/awesome-claude-video-skills`).
- `Bujiazi/MotionClone` otomatis redirect ke **`LPengYang/MotionClone`** (dideduplikasi menjadi 1 entri kanonis).
- `kajisho5/ffmepg-skill` mengembalikan **HTTP 404** -> digantikan oleh **`FFmpeg/FFmpeg`** + **`ychoi-kr/claude-ffmpeg-skill`**.
- `impertio-studio/threejs-claude-skill-package` mengembalikan **HTTP 404** -> digantikan oleh **`mromidev/claude-animated-shorts`** (Three.js + Remotion) + **`CloudAI-X/threejs-skills`**.

---

## Katalog Lengkap 85 Repositori Terverifikasi

### 1. Video Editing, Motion Graphics & Media Engine (18 Repos)

Mengubah Antigravity menjadi studio video & motion graphics otonom (browser motion, talking-head reels, shortform captions, Three.js 3D, Remotion, Manim & FFmpeg).

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 1 | [`bangtutorial/bang-motion`](https://github.com/bangtutorial/bang-motion) *(input)* | `SKILL.md` | 3.3k | `MIT` | Browser motion graphics skill (openers, promos, kinetic typography, 5 explainer styles) to single index.html |
| 2 | [`heygen-com/hyperframes`](https://github.com/heygen-com/hyperframes) *(input)* | `SKILL.md + CLI Engine` | 92.8k | `Apache-2.0` | Open-source AI video editor by HeyGen: write HTML, render deterministic MP4 or edit raw footage |
| 3 | [`yt-dlp/yt-dlp`](https://github.com/yt-dlp/yt-dlp) *(input)* | `CLI Engine` | 211.7k | `Unlicense` | Feature-rich command-line audio/video downloader for footage ingestion & reference capture |
| 4 | [`openai/whisper`](https://github.com/openai/whisper) *(input)* | `CLI Engine` | 113.8k | `MIT` | Robust speech recognition for word-level transcription, auto-captions & silence/cut detection |
| 5 | [`ychoi-kr/claude-ffmpeg-skill`](https://github.com/ychoi-kr/claude-ffmpeg-skill) *(input)* | `SKILL.md` | 77 | `MIT` | Agent skill for FFmpeg video editing, transcoding, clipping, audio mixing & filtergraphs |
| 6 | [`kurbaitaev/ghost-editor`](https://github.com/kurbaitaev/ghost-editor) *(input)* | `SKILL.md + CLI Engine` | 946 | `MIT` | Open-source AI video editor: raw talking-head take in, finished reel out across 19 visual styles |
| 7 | [`AgriciDaniel/claude-shorts`](https://github.com/AgriciDaniel/claude-shorts) *(input)* | `SKILL.md` | 611 | `MIT` | Longform-to-shortform video creator with Remotion animated captions, AI segment scoring & audio boundary snapping |
| 8 | [`CloudAI-X/threejs-skills`](https://github.com/CloudAI-X/threejs-skills) *(input)* | `SKILL.md` | 4.6k | `MIT` | Three.js 3D scene, camera choreography, shader & WebGL animation skills for coding agents |
| 9 | [`iart-ai/motion-skills`](https://github.com/iart-ai/motion-skills) *(input)* | `SKILL.md` | 2.4k | `MIT` | 56 open-source motion graphics & video skills (19 installable packs): kinetic type, data-viz, WebGL, Manim |
| 10 | [`Barty-Bart/motion-graphics`](https://github.com/Barty-Bart/motion-graphics) *(input)* | `SKILL.md` | 1.6k | `NOASSERTION` | Motion-graphics design & animation skill pack for autonomous coding agents |
| 11 | [`mattypark/Motion-graphics-skill`](https://github.com/mattypark/Motion-graphics-skill) *(input)* | `SKILL.md` | 172 | `Unspecified` | Plan, animate, edit, caption & sound-design complete videos rendered locally without After Effects |
| 12 | [`LPengYang/MotionClone`](https://github.com/LPengYang/MotionClone) *(input)* | `CLI Engine` | 632 | `Unspecified` | ICLR 2025 training-free motion cloning for controllable video generation (Bujiazi/MotionClone redirects here) |
| 13 | [`zhuyansen/awesome-claude-video-skills`](https://github.com/zhuyansen/awesome-claude-video-skills) *(input)* | `SKILL.md Catalog` | 3.0k | `NOASSERTION` | Curated directory of 180+ security-graded open-source video & motion agent skills |
| 14 | [`FFmpeg/FFmpeg`](https://github.com/FFmpeg/FFmpeg) | `CLI Engine` | 68.4k | `NOASSERTION` | Universal multimedia engine for cutting, compositing, encoding & streaming (verified base replacing 404 kajisho5/ffmepg-skill) |
| 15 | [`remotion-dev/remotion`](https://github.com/remotion-dev/remotion) | `CLI Engine` | 76.6k | `NOASSERTION` | Programmatic React video creation & headless MP4 rendering engine |
| 16 | [`remotion-dev/skills`](https://github.com/remotion-dev/skills) | `SKILL.md` | 8.4k | `Unspecified` | Official Remotion agent skills for deterministic React-based video production |
| 17 | [`mromidev/claude-animated-shorts`](https://github.com/mromidev/claude-animated-shorts) | `SKILL.md` | 5.6k | `MIT` | Three.js + Remotion animated story shorts skill (verified 3D skill replacing 404 impertio-studio/threejs-claude-skill-package) |
| 18 | [`3b1b/manim`](https://github.com/3b1b/manim) | `CLI Engine` | 97.1k | `MIT` | Programmatic mathematical & technical explanatory animation engine |

### 2. Native Google Antigravity Plugins, Harness & SDKs (11 Repos)

Ekstensi native, akselerator MCP, monitor kuota/konteks, SDK Python, dan paket skill resmi khusus ekosistem Google Antigravity IDE.

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 19 | [`google-antigravity/antigravity-sdk-python`](https://github.com/google-antigravity/antigravity-sdk-python) | `Native Antigravity Plugin` | 4.3k | `Apache-2.0` | Official Python SDK for building and orchestrating Google Antigravity agents |
| 20 | [`rmyndharis/antigravity-skills`](https://github.com/rmyndharis/antigravity-skills) | `SKILL.md` | 2.1k | `MIT` | Curated collection of production Agent Skills purpose-built for Google Antigravity |
| 21 | [`rominirani/antigravity-skills`](https://github.com/rominirani/antigravity-skills) | `SKILL.md` | 628 | `Unspecified` | Reference sample skills & patterns for Google Antigravity IDE |
| 22 | [`google-labs-code/stitch-skills`](https://github.com/google-labs-code/stitch-skills) | `SKILL.md` | 14.4k | `Apache-2.0` | Google Labs Agent Skills designed for Stitch MCP & Antigravity UI generation |
| 23 | [`google/elephant-goldfish-model`](https://github.com/google/elephant-goldfish-model) | `Native Antigravity Plugin` | 24.0k | `Apache-2.0` | Google open-source plugin for designing and reviewing software architecture with agents |
| 24 | [`google/artemis`](https://github.com/google/artemis) | `Native Antigravity Plugin` | 18.3k | `Apache-2.0` | Natural-language Android E2E automation integrated with Google Antigravity |
| 25 | [`INK-Q/agy-fast`](https://github.com/INK-Q/agy-fast) | `Native Antigravity Plugin` | 2.7k | `MIT` | Non-invasive MCP accelerator for Antigravity IDE/CLI: cuts LLM turns (-34%) & token usage (-31%) |
| 26 | [`jlcodes99/vscode-antigravity-cockpit`](https://github.com/jlcodes99/vscode-antigravity-cockpit) | `Native Antigravity Plugin` | 4.9k | `MIT` | VS Code / Antigravity extension for monitoring AI quotas, models & Webview cockpit |
| 27 | [`elviscjn-cjn/antigravity-context-viewer`](https://github.com/elviscjn-cjn/antigravity-context-viewer) | `Native Antigravity Plugin` | 2.0k | `MIT` | Real-time context window, quota, generation speed & token history dashboard for Antigravity 2.x |
| 28 | [`n2ns/antigravity-panel`](https://github.com/n2ns/antigravity-panel) | `Native Antigravity Plugin` | 954 | `Apache-2.0` | Antigravity IDE quota monitor, Brain cache manager, auto-accept mode & AI commit generator |
| 29 | [`compnew2006/Spec-Kit-Antigravity-Skills`](https://github.com/compnew2006/Spec-Kit-Antigravity-Skills) | `SKILL.md` | 75 | `Unspecified` | Spec-Driven Development autonomous SDLC skill suite tailored for Google Antigravity |

### 3. Software Engineering, Autonomous Architecture & Memory (17 Repos)

Spec-driven development, AST knowledge graph lokal, semantic LSP editing, kompresi konteks 99%, dan orkestrasi subagent.

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 30 | [`obra/superpowers`](https://github.com/obra/superpowers) | `SKILL.md` | 330.0k | `MIT` | Disciplined agentic skills framework: brainstorming, TDD, systematic debugging, plan execution & subagents |
| 31 | [`affaan-m/ECC`](https://github.com/affaan-m/ECC) | `SKILL.md` | 313.1k | `MIT` | Agent harness performance optimization: skills, instincts, persistent memory & research-first workflows |
| 32 | [`anthropics/skills`](https://github.com/anthropics/skills) | `SKILL.md` | 202.4k | `Unspecified` | Official Anthropic open Agent Skills repository (documents, frontend, MCP builder, skill-creator) |
| 33 | [`Graphify-Labs/graphify`](https://github.com/Graphify-Labs/graphify) | `SKILL.md + CLI Engine` | 155.1k | `Apache-2.0` | Local deterministic AST parser turning any codebase, SQL schema & docs into a queryable knowledge graph |
| 34 | [`github/spec-kit`](https://github.com/github/spec-kit) | `SKILL.md + CLI Engine` | 152.9k | `MIT` | GitHub official Spec-Driven Development toolkit for structured autonomous engineering |
| 35 | [`garrytan/gstack`](https://github.com/garrytan/gstack) | `SKILL.md` | 143.0k | `MIT` | 23 opinionated autonomous engineering personas: CEO, Designer, Eng Manager, Release Manager & QA |
| 36 | [`addyosmani/agent-skills`](https://github.com/addyosmani/agent-skills) | `SKILL.md` | 121.4k | `MIT` | Production-grade web & software engineering skills for AI coding agents |
| 37 | [`ComposioHQ/awesome-claude-skills`](https://github.com/ComposioHQ/awesome-claude-skills) | `SKILL.md Catalog` | 80.6k | `Unspecified` | Large curated catalog of open Agent Skills & autonomous workflow templates |
| 38 | [`colbymchenry/codegraph`](https://github.com/colbymchenry/codegraph) | `MCP Server` | 79.2k | `MIT` | Pre-indexed local code knowledge graph auto-synced on file changes for Antigravity & coding agents |
| 39 | [`gsd-build/get-shit-done`](https://github.com/gsd-build/get-shit-done) | `SKILL.md` | 64.1k | `MIT` | Lightweight meta-prompting, context engineering & spec-driven execution system |
| 40 | [`bmad-code-org/BMAD-METHOD`](https://github.com/bmad-code-org/BMAD-METHOD) | `SKILL.md` | 55.9k | `NOASSERTION` | Breakthrough Method for Agile AI-Driven Development across full product lifecycle |
| 41 | [`sickn33/agentic-awesome-skills`](https://github.com/sickn33/agentic-awesome-skills) | `SKILL.md + MCP Server` | 50.6k | `MIT` | 3,000+ reusable agent skills with local catalog discovery, plan preview, CLI & MCP |
| 42 | [`wshobson/agents`](https://github.com/wshobson/agents) | `Native Antigravity Plugin` | 43.1k | `MIT` | Cross-agent plugins, skills & commands with native Antigravity CLI generator and evals |
| 43 | [`vercel-labs/skills`](https://github.com/vercel-labs/skills) | `CLI Engine` | 41.4k | `MIT` | Open Agent Skills CLI manager (`npx skills add ...`) compatible across coding agents |
| 44 | [`mksglu/context-mode`](https://github.com/mksglu/context-mode) | `MCP Server` | 34.6k | `NOASSERTION` | Local sandbox & SQLite FTS5 search keeping heavy tool outputs out of context (99% byte reduction) |
| 45 | [`oraios/serena`](https://github.com/oraios/serena) | `MCP Server` | 31.8k | `NOASSERTION` | Semantic code retrieval & LSP-powered symbol editing MCP server for autonomous coding |
| 46 | [`gastownhall/beads`](https://github.com/gastownhall/beads) | `CLI Engine` | 29.2k | `MIT` | Persistent dependency-aware issue/memory graph upgrade for long-horizon coding agents |

### 4. Anti-Slop Guardrails, UI/UX Craft, Code Review & Security (12 Repos)

Penjaga kualitas deterministik untuk mengeliminasi tampilan UI AI-slop, prosa generik, bug statis, dan celah keamanan SAST sebelum rilis.

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 47 | [`nextlevelbuilder/ui-ux-pro-max-skill`](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `SKILL.md` | 156.0k | `MIT` | Design intelligence system eliminating generic layouts across web, mobile & dashboard UIs |
| 48 | [`pbakaus/impeccable`](https://github.com/pbakaus/impeccable) | `SKILL.md` | 119.0k | `Apache-2.0` | Design vocabulary & critique/audit workflow to catch and eliminate AI UI slop before shipping |
| 49 | [`blader/humanizer`](https://github.com/blader/humanizer) | `SKILL.md` | 75.0k | `MIT` | Removes AI-generated prose tells, puffed-up phrasing & cliché patterns from copy and docs |
| 50 | [`heydamir/unslop`](https://github.com/heydamir/unslop) | `SKILL.md` | 23.6k | `CC-BY-4.0` | Transforms vibecoded, generic AI-looking UI into intentionally designed interfaces |
| 51 | [`Motionsites-AI/claude-skill`](https://github.com/Motionsites-AI/claude-skill) | `SKILL.md` | 2.7k | `NOASSERTION` | Cinematic, award-level landing page choreography & visual hierarchy skill |
| 52 | [`Gesso-Build/skills`](https://github.com/Gesso-Build/skills) | `SKILL.md` | 95 | `MIT` | 73 deterministic HTML/CSS slop guards, exact detectors & idempotent `/gesso-critique` auto-fixes |
| 53 | [`ehmo/slopkit`](https://github.com/ehmo/slopkit) | `SKILL.md` | 116 | `MIT` | Dual anti-slop guardrails: cleans both shipped writing and agent conversation noise |
| 54 | [`astral-sh/ruff`](https://github.com/astral-sh/ruff) | `CLI Engine` | 51.6k | `MIT` | Ultra-fast Rust-based Python linter & formatter guardrail for CI and pre-commit hooks |
| 55 | [`biomejs/biome`](https://github.com/biomejs/biome) | `CLI Engine` | 26.3k | `Apache-2.0` | High-speed unified JS/TS/JSX/CSS/JSON linter & formatter guardrail |
| 56 | [`semgrep/semgrep`](https://github.com/semgrep/semgrep) | `CLI Engine` | 18.1k | `LGPL-2.1` | Multi-language static analysis engine to catch security bugs and anti-patterns locally |
| 57 | [`semgrep/mcp`](https://github.com/semgrep/mcp) | `MCP Server` | 688 | `MIT` | MCP server exposing Semgrep SAST vulnerability scanning directly to coding agents |
| 58 | [`SnailSploit/Claude-Red`](https://github.com/SnailSploit/Claude-Red) | `SKILL.md` | 11.7k | `MIT` | Structured offensive security & vulnerability auditing SKILL.md library for hardening apps |

### 5. Browser Interaction, Web Scraping & Real-Time Research (12 Repos)

Kontrol browser headless, inspeksi live Chrome DevTools, ekstraksi web terstruktur (Markdown/JSON), dan injeksi dokumentasi library terbaru.

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 59 | [`firecrawl/firecrawl`](https://github.com/firecrawl/firecrawl) | `CLI Engine` | 213.1k | `AGPL-3.0` | Agent-ready web scraping, crawling, structured extraction & markdown conversion engine |
| 60 | [`browser-use/browser-use`](https://github.com/browser-use/browser-use) | `CLI Engine` | 122.4k | `MIT` | Autonomous AI browser agent infrastructure for complex multi-step web interaction |
| 61 | [`unclecode/crawl4ai`](https://github.com/unclecode/crawl4ai) | `CLI Engine` | 88.1k | `Apache-2.0` | Open-source async LLM-friendly web crawler & clean markdown/JSON extractor |
| 62 | [`upstash/context7`](https://github.com/upstash/context7) | `MCP Server` | 65.7k | `MIT` | Live version-specific library & framework documentation MCP server (eliminates hallucinated APIs) |
| 63 | [`ChromeDevTools/chrome-devtools-mcp`](https://github.com/ChromeDevTools/chrome-devtools-mcp) | `MCP Server` | 59.8k | `Apache-2.0` | Official Chrome DevTools MCP server for live DOM, console logs, network & performance tracing |
| 64 | [`vercel-labs/agent-browser`](https://github.com/vercel-labs/agent-browser) | `CLI Engine` | 54.7k | `Apache-2.0` | Fast headless browser automation CLI built specifically for AI coding agents |
| 65 | [`microsoft/playwright-mcp`](https://github.com/microsoft/playwright-mcp) | `MCP Server` | 40.3k | `Apache-2.0` | Official Microsoft Playwright MCP server using structured accessibility snapshots |
| 66 | [`browserbase/stagehand`](https://github.com/browserbase/stagehand) | `CLI Engine` | 26.2k | `MIT` | AI-native browser automation & structured extraction SDK combining code and natural language |
| 67 | [`apify/apify-mcp-server`](https://github.com/apify/apify-mcp-server) | `MCP Server` | 18.5k | `MIT` | Official Apify MCP server connecting agents to thousands of web scrapers & actors |
| 68 | [`firecrawl/firecrawl-mcp-server`](https://github.com/firecrawl/firecrawl-mcp-server) | `MCP Server` | 8.0k | `MIT` | Official Firecrawl MCP server for real-time search, scrape, crawl, map & extract |
| 69 | [`SawyerHood/dev-browser`](https://github.com/SawyerHood/dev-browser) | `SKILL.md` | 6.8k | `MIT` | Agent skill enabling stateful, persistent interactive web browser sessions |
| 70 | [`exa-labs/exa-mcp-server`](https://github.com/exa-labs/exa-mcp-server) | `MCP Server` | 5.3k | `MIT` | Neural web search, deep research & live content retrieval MCP server |

### 6. Automated Debugging, Testing & Auto-Deployment (Vercel & GCP) (15 Repos)

E2E testing, unit test cepat, triase error produksi Sentry, dan deployment otomatis ke Vercel, Cloud Run, GKE, Cloud SQL, Firebase & Terraform.

| # | Repository | Tipe | Stars | Lisensi | Peran & Kegunaan |
| ---: | --- | --- | ---: | --- | --- |
| 71 | [`microsoft/playwright`](https://github.com/microsoft/playwright) | `CLI Engine` | 101.3k | `Apache-2.0` | Cross-browser E2E test runner, trace viewer, screenshot diffing & network interception |
| 72 | [`modelcontextprotocol/servers`](https://github.com/modelcontextprotocol/servers) | `MCP Server` | 92.4k | `NOASSERTION` | Official MCP reference servers: filesystem, git, fetch, memory & sequential-thinking |
| 73 | [`vercel-labs/agent-skills`](https://github.com/vercel-labs/agent-skills) | `SKILL.md` | 35.2k | `Unspecified` | Official Vercel React, Next.js performance, composition & deployment best-practice skills |
| 74 | [`github/github-mcp-server`](https://github.com/github/github-mcp-server) | `MCP Server` | 34.9k | `MIT` | Official GitHub MCP server for PR reviews, Actions CI debugging, issues & releases |
| 75 | [`vitest-dev/vitest`](https://github.com/vitest-dev/vitest) | `CLI Engine` | 17.5k | `MIT` | Fast Vite-native unit, component & snapshot test runner with watch/JSON reporters |
| 76 | [`googleapis/mcp-toolbox`](https://github.com/googleapis/mcp-toolbox) | `MCP Server` | 17.0k | `Apache-2.0` | Official Google MCP Toolbox for Cloud SQL, AlloyDB, Spanner, BigQuery & PostgreSQL |
| 77 | [`vercel/vercel`](https://github.com/vercel/vercel) | `CLI Engine` | 16.7k | `Apache-2.0` | Official Vercel CLI for automated preview URLs, env sync & zero-downtime production deploys |
| 78 | [`firebase/firebase-tools`](https://github.com/firebase/firebase-tools) | `CLI Engine` | 4.5k | `MIT` | Official Firebase & GCP CLI for App Hosting, Cloud Functions, Firestore & local emulators |
| 79 | [`docker/mcp-gateway`](https://github.com/docker/mcp-gateway) | `MCP Server` | 1.7k | `MIT` | Official Docker MCP Gateway for sandboxed, containerized MCP server orchestration |
| 80 | [`hashicorp/terraform-mcp-server`](https://github.com/hashicorp/terraform-mcp-server) | `MCP Server` | 1.6k | `MPL-2.0` | Official HashiCorp Terraform MCP server for GCP & multi-cloud Infrastructure as Code |
| 81 | [`getsentry/toolkit`](https://github.com/getsentry/toolkit) | `MCP Server` | 977 | `NOASSERTION` | Official Sentry agentic toolkit & MCP integration for live error triage & root-cause debugging |
| 82 | [`googleapis/gcloud-mcp`](https://github.com/googleapis/gcloud-mcp) | `MCP Server` | 959 | `Apache-2.0` | Official Google Cloud `gcloud` MCP server for autonomous GCP operations & IAM/compute management |
| 83 | [`vercel/next-devtools-mcp`](https://github.com/vercel/next-devtools-mcp) | `MCP Server` | 835 | `MIT` | Official Next.js DevTools MCP server exposing live build errors, routes & runtime diagnostics |
| 84 | [`GoogleCloudPlatform/cloud-run-mcp`](https://github.com/GoogleCloudPlatform/cloud-run-mcp) | `MCP Server` | 641 | `Apache-2.0` | Official GCP Cloud Run MCP server for one-shot container builds & serverless deployments |
| 85 | [`GoogleCloudPlatform/gke-mcp`](https://github.com/GoogleCloudPlatform/gke-mcp) | `MCP Server` | 170 | `Apache-2.0` | Official Google Kubernetes Engine (GKE) MCP server for cluster inspection, logs & rollouts |

## Panduan Lanjutan

- [Arsitektur & Strategi Context Budget](docs/ARCHITECTURE.md)
- [Panduan Pipeline Video Editing & Motion Graphics](docs/VIDEO-PIPELINE-GUIDE.md)
- [Panduan Automated Testing & Deploy Vercel + GCP](docs/DEPLOYMENT-VERCEL-GCP.md)
- Buka `index.html` di browser untuk menjelajahi 85 repositori secara interaktif dan menghasilkan perintah instalasi kustom.

## Verifikasi & Testing

```bash
python3 scripts/verify-catalog.py
pytest -q
```
