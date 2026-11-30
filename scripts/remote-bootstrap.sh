#!/usr/bin/env bash
set -euo pipefail

# Antigravity Autonomous Stack — Global Remote Cloud Bootstrapper
# Idempotent, non-interactive setup for remote cloud VMs, Codespaces, and Antigravity sessions.
# Installs global skills (outside any project folder) + core CLI engines + optional account defaults.
#
# One-liner usage:
#   curl -fsSL https://raw.githubusercontent.com/Eugenewijaya/antigravity-autonomous-stack/main/scripts/remote-bootstrap.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/Eugenewijaya/antigravity-autonomous-stack/main/scripts/remote-bootstrap.sh | GCP_ACCOUNT=evidhuang@gmail.com bash

REPO_URL="${ANTIGRAVITY_STACK_REPO:-https://github.com/Eugenewijaya/antigravity-autonomous-stack.git}"
GLOBAL_HOME="${ANTIGRAVITY_STACK_HOME:-$HOME/.antigravity-stack}"
SKILLS_DIRS=(
  "$HOME/.gemini/antigravity/skills"
  "$HOME/.agents/skills"
)
GCP_ACCOUNT="${GCP_ACCOUNT:-evidhuang@gmail.com}"
PROFILE="${ANTIGRAVITY_STACK_PROFILE:-all}"
INSTALL_UPSTREAM="${ANTIGRAVITY_STACK_UPSTREAM:-false}"

export DEBIAN_FRONTEND=noninteractive

echo "==> [1/5] Syncing Antigravity Autonomous Stack to $GLOBAL_HOME"
if [[ -d "$GLOBAL_HOME/.git" ]]; then
  git -C "$GLOBAL_HOME" pull --ff-only --quiet || true
else
  mkdir -p "$(dirname "$GLOBAL_HOME")"
  git clone --depth 1 "$REPO_URL" "$GLOBAL_HOME"
fi

echo "==> [2/5] Installing global SKILL.md orchestrators (accessible from any project)"
for sdir in "${SKILLS_DIRS[@]}"; do
  mkdir -p "$sdir"
  mkdir -p "$sdir/antigravity-autonomous-stack"
  cp "$GLOBAL_HOME/SKILL.md" "$sdir/antigravity-autonomous-stack/SKILL.md"
  for sub in video-editor-studio autonomous-swe-architect anti-slop-guardrails browser-research-agent deploy-vercel-gcp; do
    mkdir -p "$sdir/$sub"
    cp -R "$GLOBAL_HOME/skills/$sub/." "$sdir/$sub/"
  done
done

if [[ "$INSTALL_UPSTREAM" == "true" ]]; then
  bash "$GLOBAL_HOME/scripts/install.sh" --profile "$PROFILE" --upstream --skills-dir "$HOME/.gemini/antigravity/skills"
fi

echo "==> [3/5] Installing core CLI engines (ffmpeg, yt-dlp, ruff, biome, vercel)"
# Install ffmpeg via apt-get if missing and sudo is available
if ! command -v ffmpeg >/dev/null 2>&1; then
  if command -v sudo >/dev/null 2>&1 && command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update -qq && sudo apt-get install -y -qq ffmpeg >/dev/null
  fi
fi

# Install lightweight 100% FREE Python CLIs (yt-dlp, ruff, faster-whisper, semgrep, crawl4ai, uv) into user pip bin
if command -v python3 >/dev/null 2>&1 && command -v pip >/dev/null 2>&1; then
  pip install --user --quiet --break-system-packages yt-dlp ruff faster-whisper semgrep crawl4ai uv 2>/dev/null \
    || pip install --user --quiet yt-dlp ruff faster-whisper semgrep crawl4ai uv 2>/dev/null || true
fi

# Install Node global CLIs (biome, vercel, firebase-tools, agent-browser, skills) into user npm prefix so no root is needed
if command -v npm >/dev/null 2>&1; then
  NPM_GLOBAL="$HOME/.npm-global"
  mkdir -p "$NPM_GLOBAL"
  npm config set prefix "$NPM_GLOBAL" >/dev/null 2>&1 || true
  if ! command -v vercel >/dev/null 2>&1 || ! command -v firebase >/dev/null 2>&1 || ! command -v agent-browser >/dev/null 2>&1; then
    npm install -g --silent vercel @biomejs/biome firebase-tools agent-browser skills >/dev/null 2>&1 || true
  fi
fi

# Merge 100% free-forever MCP profile automatically (skips paid API keys & billable cloud MCPs)
if [[ -f "$GLOBAL_HOME/mcp/profiles/free-forever.json" ]]; then
  bash "$GLOBAL_HOME/scripts/install.sh" --profile "$PROFILE" --merge-mcp free-forever >/dev/null 2>&1 || true
fi

# Install Google Cloud CLI (gcloud) into persistent ~/.local/google-cloud-sdk
if ! command -v gcloud >/dev/null 2>&1 && [[ ! -x "$HOME/.local/google-cloud-sdk/bin/gcloud" ]]; then
  ARCH="$(uname -m)"
  if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    GCLOUD_ARCH="arm"
  else
    GCLOUD_ARCH="x86_64"
  fi
  mkdir -p "$HOME/.local"
  if curl -fsSL "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-cli-linux-${GCLOUD_ARCH}.tar.gz" -o /tmp/gcloud.tar.gz 2>/dev/null; then
    tar -xzf /tmp/gcloud.tar.gz -C "$HOME/.local"
    rm -f /tmp/gcloud.tar.gz
    "$HOME/.local/google-cloud-sdk/install.sh" --quiet --usage-reporting=false --path-update=false --command-completion=false >/dev/null 2>&1 || true
  fi
fi

echo "==> [4/5] Persisting PATH & account environment defaults in ~/.bashrc"
touch "$HOME/.bashrc"
sed -i '/case \$- in/,/esac/d' "$HOME/.bashrc" 2>/dev/null || true

add_bashrc_line() {
  local line="$1"
  grep -qxF "$line" "$HOME/.bashrc" || echo "$line" >> "$HOME/.bashrc"
}

add_bashrc_line 'export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.local/google-cloud-sdk/bin:$PATH"'
add_bashrc_line "export ANTIGRAVITY_STACK_HOME=\"$GLOBAL_HOME\""
add_bashrc_line "export ANTIGRAVITY_DEFAULT_ACCOUNT=\"$GCP_ACCOUNT\""

export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.local/google-cloud-sdk/bin:$PATH"

# If gcloud is installed and the target account is already authorized, activate it automatically
if command -v gcloud >/dev/null 2>&1; then
  if gcloud auth list --format="value(account)" 2>/dev/null | grep -qxF "$GCP_ACCOUNT"; then
    gcloud config set account "$GCP_ACCOUNT" >/dev/null 2>&1 || true
    echo "    [OK] Activated gcloud account: $GCP_ACCOUNT"
  else
    echo "    [INFO] gcloud installed; run 'gcloud auth login $GCP_ACCOUNT --no-launch-browser' once to authorize GCP."
  fi
fi

echo "==> [5/5] Verifying installed global toolchain (100% Free Tier / OSS)"
for bin in git node npx python3 ffmpeg yt-dlp ruff biome semgrep uv uvx agent-browser skills vercel firebase gcloud; do
  if command -v "$bin" >/dev/null 2>&1; then
    echo "  [OK]      $bin -> $(command -v "$bin")"
  else
    echo "  [MISSING] $bin"
  fi
done
echo "==> Global Remote Cloud Bootstrap complete! (Stack: $GLOBAL_HOME | Default account: $GCP_ACCOUNT)"
