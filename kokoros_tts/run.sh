#!/usr/bin/env bash
set -euo pipefail

OPTIONS_FILE="/data/options.json"

read_option() {
  local key="$1"
  local default_val="$2"
  if [[ -r "${OPTIONS_FILE}" ]]; then
    jq -r --arg k "${key}" --arg d "${default_val}" '.[$k] // $d | tostring' "${OPTIONS_FILE}"
  else
    printf '%s\n' "${default_val}"
  fi
}

MODEL_VARIANT="$(read_option "model_variant" "int8")"
INSTANCES="$(read_option "instances" "1")"
DEFAULT_VOICE="$(read_option "default_voice" "bm_george")"
RUST_LOG_LEVEL="$(read_option "rust_log" "info")"

case "${MODEL_VARIANT}" in
  int8)
    MODEL_PATH="/app/checkpoints/kokoro-v1.0.int8.onnx"
    ;;
  fp32)
    MODEL_PATH="/app/checkpoints/kokoro-v1.0.onnx"
    ;;
  *)
    echo "Unsupported model_variant '${MODEL_VARIANT}', falling back to int8" >&2
    MODEL_PATH="/app/checkpoints/kokoro-v1.0.int8.onnx"
    ;;
esac

DATA_PATH="/app/data/voices-v1.0.bin"

if [[ ! -s "${MODEL_PATH}" ]]; then
  echo "Missing ONNX model file: ${MODEL_PATH}" >&2
  exit 1
fi

if [[ ! -s "${DATA_PATH}" ]]; then
  echo "Missing voices data file: ${DATA_PATH}" >&2
  exit 1
fi

export RUST_LOG="${RUST_LOG_LEVEL}"

cd /app
exec /app/target/release/koko \
  -m "${MODEL_PATH}" \
  -d "${DATA_PATH}" \
  -s "${DEFAULT_VOICE}" \
  -l en-gb-x-rp \
  --instances "${INSTANCES}" \
  openai --ip 0.0.0.0 --port 8881
