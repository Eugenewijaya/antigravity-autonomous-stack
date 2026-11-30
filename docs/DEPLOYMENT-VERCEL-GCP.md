# Automated Testing & Cloud Deployment Guide (Vercel + Google Cloud Platform)

Panduan menjalankan siklus penuh **Test -> Debug -> Preview -> Production Deploy** secara otonom dari Google Antigravity IDE ke **Vercel** dan **GCP**.

## 1. Pre-Deploy Quality & Security Gate

```bash
# Static guardrails
npx @biomejs/biome check .
ruff check .
semgrep scan --config auto --error

# Unit + E2E tests
npx vitest run
npx playwright test --reporter=list
```

## 2. Deployment Otomatis ke Vercel

1. Instal skill resmi Vercel & CLI:
   ```bash
   npx skills add vercel-labs/agent-skills
   npm i -g vercel
   vercel login
   ```
2. Aktifkan **`vercel/next-devtools-mcp`** untuk inspeksi error build & hydration secara real-time.
3. Jalankan preview deploy -> jalankan smoke test Playwright terhadap preview URL -> promosikan ke produksi:
   ```bash
   vercel deploy --yes
   vercel deploy --prod --yes
   ```

## 3. Deployment Otomatis ke Google Cloud Platform (GCP)

1. Gabungkan profil MCP Cloud ke Antigravity:
   ```bash
   ./scripts/install.sh --profile cloud --merge-mcp cloud-vercel-gcp
   ```
2. Autentikasi Google Cloud CLI:
   ```bash
   gcloud auth login
   gcloud auth application-default login
   gcloud config set project <YOUR_GCP_PROJECT_ID>
   ```
3. Gunakan MCP server resmi Google sesuai workload:
   - **Cloud Run (Serverless Container / Next.js / FastAPI)**: `GoogleCloudPlatform/cloud-run-mcp` + `googleapis/gcloud-mcp`
   - **GKE (Kubernetes)**: `GoogleCloudPlatform/gke-mcp`
   - **Cloud SQL / AlloyDB / Spanner / BigQuery**: `googleapis/mcp-toolbox`
   - **Firebase Hosting / Functions / Firestore**: `firebase/firebase-tools`
   - **Infrastructure as Code**: `hashicorp/terraform-mcp-server`

## 4. Environment Variables (MCP Secrets)

Jangan pernah menuliskan API key langsung di `mcp_config.json`. Export di shell atau secret manager lokal Anda:

```bash
export GITHUB_PERSONAL_ACCESS_TOKEN="ghp_..."
export FIRECRAWL_API_KEY="fc-..."
export EXA_API_KEY="..."
export APIFY_TOKEN="..."
export SENTRY_ACCESS_TOKEN="sntrys_..."
```
