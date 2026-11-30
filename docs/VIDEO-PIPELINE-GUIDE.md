# Autonomous Video Editing & Motion Graphics Pipeline

Panduan praktis mengubah Google Antigravity IDE menjadi **Video Editor & Motion Studio** otonom menggunakan 18 repositori video editing terverifikasi.

## Pipeline End-to-End

```mermaid
flowchart LR
    A["1. Ingest (yt-dlp / Footage)"] --> B["2. Transcribe (openai/whisper)"]
    B --> C["3. Edit Decision List (ghost-editor / claude-shorts)"]
    C --> D["4. Motion & 3D (bang-motion / hyperframes / Remotion / Three.js / Manim)"]
    D --> E["5. Master & Loudness (FFmpeg + claude-ffmpeg-skill)"]
    E --> F["6. Visual QA (ffprobe + Frame Snapshots)"]
```

## Quick Setup — Video Profile

### Linux / macOS
```bash
./scripts/install.sh --profile video --upstream
pip install -U yt-dlp openai-whisper manim
# Install FFmpeg: sudo apt-get install -y ffmpeg  (macOS: brew install ffmpeg)
```

### Windows (PowerShell)
```powershell
.\scripts\install.ps1 -Profile video -Upstream
winget install Gyan.FFmpeg
pip install -U yt-dlp openai-whisper
```

## Resep Workflow Siap Pakai

### 1. Opener / Promo / Explainer Video dalam 1 File HTML (`bangtutorial/bang-motion` + `heygen-com/hyperframes`)
- Gunakan **`bang-motion`** untuk motion graphics browser 60fps tanpa dependensi berat (single `index.html`).
- Gunakan **`hyperframes`** jika hasil HTML/CSS/JS harus dirender deterministik menjadi `.mp4` atau dikomposit di atas rekaman asli.

### 2. Talking-Head Mentah -> Reel / TikTok Siap Upload (`openai/whisper` + `kurbaitaev/ghost-editor` + `AgriciDaniel/claude-shorts`)
1. Transkrip dengan timestamp per kata:
   ```bash
   whisper raw_talking_head.mp4 --model medium --word_timestamps True --output_format json
   ```
2. Biarkan Antigravity membaca JSON transkrip, memotong dead-air > 0.35 detik, menandai hook 3 detik pertama, dan menerapkan 19 preset gaya (`ghost-editor`) atau animated Remotion captions (`claude-shorts`).
3. Normalisasi audio ke `-14 LUFS` dan verifikasi dengan `ffprobe`.

### 3. 3D Animated Shorts & Tech Explainers (`CloudAI-X/threejs-skills` + `mromidev/claude-animated-shorts` + `3b1b/manim`)
- Gunakan **`mromidev/claude-animated-shorts`** (pengganti terverifikasi untuk repo 404 `impertio-studio/threejs-claude-skill-package`) + **`CloudAI-X/threejs-skills`** untuk adegan 3D WebGL + Remotion.
- Gunakan **`3b1b/manim`** untuk visualisasi matematika, arsitektur sistem, dan grafik animasi vektor tajam.

## Catatan Audit Repo Video Awal

Saat verifikasi live via GitHub API (`2026-11-30`):
- `kajisho5/ffmepg-skill` mengembalikan **HTTP 404** -> digantikan oleh **`FFmpeg/FFmpeg`** (engine inti) + **`ychoi-kr/claude-ffmpeg-skill`** (aktif).
- `impertio-studio/threejs-claude-skill-package` mengembalikan **HTTP 404** -> digantikan oleh **`mromidev/claude-animated-shorts`** (5.6k+ stars) + **`CloudAI-X/threejs-skills`** (4.5k+ stars).
- `Bujiazi/MotionClone` otomatis redirect ke **`LPengYang/MotionClone`** -> dideduplikasi menjadi 1 entri kanonis.
