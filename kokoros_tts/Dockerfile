FROM ghcr.io/lucasjinreal/kokoros:main

ARG BUILD_VERSION
ARG BUILD_ARCH

LABEL \
  io.hass.version="${BUILD_VERSION}" \
  io.hass.type="addon" \
  io.hass.arch="${BUILD_ARCH}" \
  org.opencontainers.image.title="Kokoros Rust TTS (ONNX INT8)" \
  org.opencontainers.image.source="https://github.com/lucasjinreal/Kokoros"

RUN apt-get update -qq \
  && apt-get install -y --no-install-recommends ca-certificates curl jq \
  && rm -rf /var/lib/apt/lists/* \
  && curl -fsSL "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/kokoro-v1.0.int8.onnx" \
     -o /app/checkpoints/kokoro-v1.0.int8.onnx \
  && test -s /app/checkpoints/kokoro-v1.0.int8.onnx \
  && test -s /app/data/voices-v1.0.bin

COPY run.sh /run.sh
RUN chmod a+x /run.sh

EXPOSE 8881

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -fsS -o /dev/null http://127.0.0.1:8881/ || exit 1

ENTRYPOINT ["/run.sh"]
