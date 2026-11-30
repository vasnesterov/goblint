# Goblint v2.9.0, pinned by digest, plus the library headers needed to preprocess the real programs.
FROM ghcr.io/goblint/analyzer@sha256:baedfc5454d778fecac805c2ee75d81cf31b64d73c4d9f00adc3dcee01a4ae9c
RUN apt-get update && apt-get install -y --no-install-recommends \
      zlib1g-dev libpcre3-dev liblzma-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*
