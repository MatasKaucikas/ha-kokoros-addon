# Kokoros Rust TTS (ONNX INT8)

Runs [lucasjinreal/Kokoros](https://github.com/lucasjinreal/Kokoros) locally on `amd64` CPU using ONNX Runtime (`kokoro-v1.0.int8.onnx` or `kokoro-v1.0.onnx`) with an OpenAI-compatible API on port `8881`.

## Configuration Options

- **model_variant** (`int8` | `fp32`, default `int8`): Selects the quantized INT8 ONNX model (`92.3 MB`, faster on CPU with near-identical quality) or the full FP32 ONNX model.
- **instances** (`1..4`, default `1`): Number of worker instances loaded in parallel (each instance loads a copy of the ONNX session into RAM; `1` is best on 8 GB HAOS hosts).
- **default_voice** (default `bm_george`): Default Kokoro voice when a caller omits one. Note: `openai_tts` sends the voice configured on its own profile.
- **rust_log** (`error` | `warn` | `info` | `debug`, default `info`): Log verbosity.

## Running Alongside Kokoro-FastAPI

This add-on exposes port **`8881`** so you can keep `Kokoro-FastAPI (CPU)` running on port `8880` for side-by-side latency/quality comparison.

1. Start **Kokoros Rust TTS (ONNX INT8)** and wait for `Starting OpenAI-compatible HTTP server` in the logs.
2. In Home Assistant **Settings → Devices & Services → Add Integration → OpenAI TTS** (or reconfigure an existing `openai_tts` entry):
   - **URL (Local `/addons/` install):** `http://local-kokoros-tts:8881/v1/audio/speech`
   - **URL (GitHub repository install):** `http://<repo-slug>-kokoros-tts:8881/v1/audio/speech`
   - **Model:** `kokoro`
   - **Voice:** `bm_george`
   - **Audio Format:** `pcm` (or `mp3`)
   - **Normalize audio:** `off` (`false`)
   - **Stream audio / Stream pipelining:** `on` (`true`)
