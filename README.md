# Local Rust Voice Add-ons (`Kokoros Rust TTS`)

Packages [`lucasjinreal/Kokoros`](https://github.com/lucasjinreal/Kokoros) as an offline Home Assistant OS (`amd64`) add-on exposing an OpenAI-compatible `/v1/audio/speech` endpoint on port `8881` using ONNX Runtime (`int8` by default, or `fp32`).

## Deployment Options

> **Note:** Home Assistant OS's `File editor` add-on does not mount `/addons`, so deploy using either option below.

### Option A — Push to GitHub (recommended for 1-click Supervisor install)

1. Push the contents of this folder (`repository.yaml` + `kokoros_tts/`) to a public or private GitHub repository.
2. Share the GitHub repository URL in chat (or add it in **Settings → Apps → ⋮ → Repositories**), and I can add the repository, build/start the add-on, benchmark `Kokoros` (`8881`) head-to-head against `Kokoro-FastAPI` (`8880`), and switch `Jarvis Kokoro` once verified.

### Option B — Copy directly into `/addons/` on Home Assistant OS

1. Copy the `kokoros_tts/` directory to `/addons/kokoros_tts/` on your HAOS host (via **Terminal & SSH**, **Samba share**, or **Studio Code Server**).
2. In Home Assistant, go to **Settings → Apps → Install Apps → ⋮ → Check for updates** to reload Local apps.
3. Install and start **Kokoros Rust TTS (ONNX INT8)**.
4. Point `OpenAI TTS` (`openai_tts`) to:
   - **Local `/addons/` install:** `http://local-kokoros-tts:8881/v1/audio/speech`
   - **GitHub repo install:** `http://<repo-slug>-kokoros-tts:8881/v1/audio/speech`
   with **Voice:** `bm_george`, **Audio format:** `pcm` (or `mp3`), **Normalize audio:** `off`, **Stream audio:** `on`, **Stream pipelining:** `on`.
