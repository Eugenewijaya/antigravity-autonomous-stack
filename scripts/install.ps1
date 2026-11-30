<#
.SYNOPSIS
  Antigravity Autonomous Stack — Modular Windows PowerShell Installer
.EXAMPLE
  .\scripts\install.ps1 -Profile video -Upstream
  .\scripts\install.ps1 -Profile all -MergeMcp minimal-swe
#>
param(
  [ValidateSet("all", "video", "swe", "anti-slop", "browser", "cloud")]
  [string]$Profile = "all",
  [string]$SkillsDir = "$env:USERPROFILE\.gemini\antigravity\skills",
  [string]$McpConfigPath = "$env:USERPROFILE\.gemini\antigravity\mcp_config.json",
  [switch]$Upstream,
  [ValidateSet("", "free-forever", "minimal-swe", "browser-qa", "cloud-vercel-gcp", "security-guardrails", "full")]
  [string]$MergeMcp = "",
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

Write-Host "==> Antigravity Autonomous Stack Installer (Windows)" -ForegroundColor Cyan
Write-Host "    Profile:    $Profile"
Write-Host "    Skills Dir: $SkillsDir"
Write-Host "    Dry Run:    $DryRun"

if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null }

function Install-LocalSkill($Name) {
  $Src = Join-Path $RepoRoot "skills\$Name"
  $Dst = Join-Path $SkillsDir $Name
  Write-Host "  [+] Installing bundled skill: $Name -> $Dst" -ForegroundColor Green
  if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $Dst | Out-Null
    Copy-Item -Path "$Src\*" -Destination $Dst -Recurse -Force
  }
}

$MasterDst = Join-Path $SkillsDir "antigravity-autonomous-stack"
Write-Host "  [+] Installing master orchestrator -> $MasterDst" -ForegroundColor Green
if (-not $DryRun) {
  New-Item -ItemType Directory -Force -Path $MasterDst | Out-Null
  Copy-Item -Path (Join-Path $RepoRoot "SKILL.md") -Destination (Join-Path $MasterDst "SKILL.md") -Force
}

$Map = @{
  "video"     = @("video-editor-studio")
  "swe"       = @("autonomous-swe-architect")
  "anti-slop" = @("anti-slop-guardrails")
  "browser"   = @("browser-research-agent")
  "cloud"     = @("deploy-vercel-gcp")
  "all"       = @("video-editor-studio", "autonomous-swe-architect", "anti-slop-guardrails", "browser-research-agent", "deploy-vercel-gcp")
}
foreach ($Skill in $Map[$Profile]) { Install-LocalSkill $Skill }

if ($Upstream) {
  $UpstreamDir = Join-Path $SkillsDir "upstream"
  if (-not $DryRun) { New-Item -ItemType Directory -Force -Path $UpstreamDir | Out-Null }
  $Repos = @()
  if ($Profile -in @("all", "video")) {
    $Repos += @(
      "bangtutorial/bang-motion", "heygen-com/hyperframes", "ychoi-kr/claude-ffmpeg-skill",
      "kurbaitaev/ghost-editor", "AgriciDaniel/claude-shorts", "CloudAI-X/threejs-skills",
      "iart-ai/motion-skills", "Barty-Bart/motion-graphics", "mattypark/Motion-graphics-skill",
      "remotion-dev/skills", "mromidev/claude-animated-shorts"
    )
  }
  if ($Profile -in @("all", "swe")) {
    $Repos += @("obra/superpowers", "affaan-m/ECC", "anthropics/skills", "addyosmani/agent-skills", "rmyndharis/antigravity-skills", "google-labs-code/stitch-skills")
  }
  if ($Profile -in @("all", "anti-slop")) {
    $Repos += @("nextlevelbuilder/ui-ux-pro-max-skill", "pbakaus/impeccable", "blader/humanizer", "heydamir/unslop", "Gesso-Build/skills")
  }
  if ($Profile -in @("all", "browser")) { $Repos += @("SawyerHood/dev-browser") }
  if ($Profile -in @("all", "cloud"))   { $Repos += @("vercel-labs/agent-skills") }

  foreach ($Slug in $Repos) {
    $Folder = $Slug -replace "/", "__"
    $Dest = Join-Path $UpstreamDir $Folder
    if (Test-Path (Join-Path $Dest ".git")) {
      Write-Host "  [~] Updating $Slug"
      if (-not $DryRun) { git -C $Dest pull --ff-only --quiet }
    } else {
      Write-Host "  [+] Cloning $Slug"
      if (-not $DryRun) { git clone --depth 1 "https://github.com/$Slug.git" $Dest }
    }
  }
}

if ($MergeMcp -ne "") {
  $SrcMcp = if ($MergeMcp -eq "full") { Join-Path $RepoRoot "mcp\mcp_config.json" } else { Join-Path $RepoRoot "mcp\profiles\$MergeMcp.json" }
  Write-Host "==> Merging MCP profile ($MergeMcp) into $McpConfigPath" -ForegroundColor Cyan
  if (-not $DryRun) {
    $Parent = Split-Path -Parent $McpConfigPath
    New-Item -ItemType Directory -Force -Path $Parent | Out-Null
    $DstObj = @{ mcpServers = @{} }
    if (Test-Path $McpConfigPath) {
      Copy-Item $McpConfigPath "$McpConfigPath.bak.$(Get-Date -Format 'yyyyMMddHHmmss')"
      $Parsed = Get-Content $McpConfigPath -Raw | ConvertFrom-Json
      if ($Parsed.mcpServers) {
        $Parsed.mcpServers.PSObject.Properties | ForEach-Object { $DstObj.mcpServers[$_.Name] = $_.Value }
      }
    }
    $SrcParsed = Get-Content $SrcMcp -Raw | ConvertFrom-Json
    $SrcParsed.mcpServers.PSObject.Properties | ForEach-Object { $DstObj.mcpServers[$_.Name] = $_.Value }
    $DstObj | ConvertTo-Json -Depth 10 | Set-Content -Path $McpConfigPath -Encoding UTF8
  }
}

Write-Host "==> Checking CLI tools on PATH:" -ForegroundColor Cyan
foreach ($Tool in @("git", "node", "npx", "python", "ffmpeg", "yt-dlp", "whisper", "ruff", "biome", "vercel", "gcloud", "firebase", "docker")) {
  if (Get-Command $Tool -ErrorAction SilentlyContinue) {
    Write-Host "  [OK]      $Tool" -ForegroundColor Green
  } else {
    Write-Host "  [MISSING] $Tool" -ForegroundColor Yellow
  }
}
Write-Host "==> Done!" -ForegroundColor Cyan
