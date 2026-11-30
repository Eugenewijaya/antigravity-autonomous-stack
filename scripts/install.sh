#!/usr/bin/env bash
set -euo pipefail

# Antigravity Autonomous Stack — Modular Installer (Linux / macOS)
# Installs bundled SKILL.md orchestrators, clones selected upstream skill repos,
# optionally checks CLI engines, and safely merges an Antigravity MCP profile.

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="${ANTIGRAVITY_SKILLS_DIR:-$HOME/.gemini/antigravity/skills}"
MCP_CONFIG_PATH="${ANTIGRAVITY_MCP_CONFIG:-$HOME/.gemini/antigravity/mcp_config.json}"
PROFILE="all"
DRY_RUN=false
INSTALL_UPSTREAM=false
MERGE_MCP=""

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [OPTIONS]

Options:
  --profile <name>      Profile to install: all | video | swe | anti-slop | browser | cloud (default: all)
  --skills-dir <path>   Target Antigravity skills directory (default: ~/.gemini/antigravity/skills)
  --upstream            Also install curated upstream SKILL.md repos via git clone (--depth 1)
  --merge-mcp <profile> Safely merge MCP profile into mcp_config.json: free-forever | minimal-swe | browser-qa | cloud-vercel-gcp | security-guardrails | full
  --dry-run             Print actions without modifying the filesystem
  -h, --help            Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --profile) PROFILE="$2"; shift 2 ;;
    --skills-dir) SKILLS_DIR="$2"; shift 2 ;;
    --upstream) INSTALL_UPSTREAM=true; shift ;;
    --merge-mcp) MERGE_MCP="$2"; shift 2 ;;
    --dry-run) DRY_RUN=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

run_cmd() {
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

echo "==> Antigravity Autonomous Stack Installer"
echo "    Profile:    $PROFILE"
echo "    Skills Dir: $SKILLS_DIR"
echo "    Dry Run:    $DRY_RUN"

run_cmd mkdir -p "$SKILLS_DIR"

install_local_skill() {
  local name="$1"
  local src="$REPO_ROOT/skills/$name"
  local dst="$SKILLS_DIR/$name"
  echo "  [+] Installing bundled skill: $name -> $dst"
  run_cmd mkdir -p "$dst"
  run_cmd cp -R "$src/." "$dst/"
}

# Always install root master orchestrator
echo "  [+] Installing master orchestrator skill -> $SKILLS_DIR/antigravity-autonomous-stack"
run_cmd mkdir -p "$SKILLS_DIR/antigravity-autonomous-stack"
run_cmd cp "$REPO_ROOT/SKILL.md" "$SKILLS_DIR/antigravity-autonomous-stack/SKILL.md"

case "$PROFILE" in
  all)
    install_local_skill "video-editor-studio"
    install_local_skill "autonomous-swe-architect"
    install_local_skill "anti-slop-guardrails"
    install_local_skill "browser-research-agent"
    install_local_skill "deploy-vercel-gcp"
    ;;
  video)     install_local_skill "video-editor-studio" ;;
  swe)       install_local_skill "autonomous-swe-architect" ;;
  anti-slop) install_local_skill "anti-slop-guardrails" ;;
  browser)   install_local_skill "browser-research-agent" ;;
  cloud)     install_local_skill "deploy-vercel-gcp" ;;
  *) echo "Invalid profile: $PROFILE" >&2; exit 1 ;;
esac

if [[ "$INSTALL_UPSTREAM" == "true" ]]; then
  echo "==> Installing upstream SKILL.md repositories for profile: $PROFILE"
  UPSTREAM_DIR="$SKILLS_DIR/upstream"
  run_cmd mkdir -p "$UPSTREAM_DIR"

  VIDEO_REPOS=(
    "bangtutorial/bang-motion"
    "heygen-com/hyperframes"
    "ychoi-kr/claude-ffmpeg-skill"
    "kurbaitaev/ghost-editor"
    "AgriciDaniel/claude-shorts"
    "CloudAI-X/threejs-skills"
    "iart-ai/motion-skills"
    "Barty-Bart/motion-graphics"
    "mattypark/Motion-graphics-skill"
    "remotion-dev/skills"
    "mromidev/claude-animated-shorts"
  )
  SWE_REPOS=(
    "obra/superpowers"
    "affaan-m/ECC"
    "anthropics/skills"
    "addyosmani/agent-skills"
    "rmyndharis/antigravity-skills"
    "google-labs-code/stitch-skills"
  )
  ANTISLOP_REPOS=(
    "nextlevelbuilder/ui-ux-pro-max-skill"
    "pbakaus/impeccable"
    "blader/humanizer"
    "heydamir/unslop"
    "Gesso-Build/skills"
  )
  BROWSER_REPOS=("SawyerHood/dev-browser")
  CLOUD_REPOS=("vercel-labs/agent-skills")

  TARGET_REPOS=()
  [[ "$PROFILE" == "all" || "$PROFILE" == "video" ]]     && TARGET_REPOS+=("${VIDEO_REPOS[@]}")
  [[ "$PROFILE" == "all" || "$PROFILE" == "swe" ]]       && TARGET_REPOS+=("${SWE_REPOS[@]}")
  [[ "$PROFILE" == "all" || "$PROFILE" == "anti-slop" ]] && TARGET_REPOS+=("${ANTISLOP_REPOS[@]}")
  [[ "$PROFILE" == "all" || "$PROFILE" == "browser" ]]   && TARGET_REPOS+=("${BROWSER_REPOS[@]}")
  [[ "$PROFILE" == "all" || "$PROFILE" == "cloud" ]]     && TARGET_REPOS+=("${CLOUD_REPOS[@]}")

  for slug in "${TARGET_REPOS[@]}"; do
    folder_name="${slug//\//__}"
    dest="$UPSTREAM_DIR/$folder_name"
    if [[ -d "$dest/.git" ]]; then
      echo "  [~] Updating $slug"
      run_cmd git -C "$dest" pull --ff-only --quiet
    else
      echo "  [+] Cloning $slug"
      run_cmd git clone --depth 1 "https://github.com/$slug.git" "$dest"
    fi
  done
fi

if [[ -n "$MERGE_MCP" ]]; then
  if [[ "$MERGE_MCP" == "full" ]]; then
    SRC_MCP="$REPO_ROOT/mcp/mcp_config.json"
  else
    SRC_MCP="$REPO_ROOT/mcp/profiles/$MERGE_MCP.json"
  fi
  if [[ ! -f "$SRC_MCP" ]]; then
    echo "MCP profile not found: $SRC_MCP" >&2
    exit 1
  fi
  echo "==> Merging MCP profile ($MERGE_MCP) into $MCP_CONFIG_PATH"
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "[dry-run] Backup $MCP_CONFIG_PATH (if exists) and merge $SRC_MCP"
  else
    mkdir -p "$(dirname "$MCP_CONFIG_PATH")"
    if [[ -f "$MCP_CONFIG_PATH" ]]; then
      cp "$MCP_CONFIG_PATH" "${MCP_CONFIG_PATH}.bak.$(date +%Y%m%d%H%M%S)"
    fi
    python3 - "$MCP_CONFIG_PATH" "$SRC_MCP" <<'PYEOF'
import json, os, sys
dst_path, src_path = sys.argv[1], sys.argv[2]
dst = {"mcpServers": {}}
if os.path.exists(dst_path):
    with open(dst_path) as f:
        dst = json.load(f)
dst.setdefault("mcpServers", {})
with open(src_path) as f:
    src = json.load(f)
dst["mcpServers"].update(src.get("mcpServers", {}))
with open(dst_path, "w") as f:
    json.dump(dst, f, indent=2)
print(f"Merged {len(src.get('mcpServers', {}))} MCP servers into {dst_path}")
PYEOF
  fi
fi

echo "==> Checking core CLI engines on PATH:"
for bin in git node npx python3 ffmpeg yt-dlp whisper ruff biome semgrep vercel gcloud firebase docker; do
  if command -v "$bin" >/dev/null 2>&1; then
    echo "  [OK]      $bin ($(command -v "$bin"))"
  else
    echo "  [MISSING] $bin"
  fi
done

echo "==> Done! Open Google Antigravity IDE to use your newly installed skills."
