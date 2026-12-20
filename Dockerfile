FROM debian:bookworm-slim
ARG GLASSWEAVE_VERSION=0.2.3
ARG GLASSWEAVE_LINUX_SHA256=9ff5ec5242699bdae29e4d6889d36b7cf864e63a51f5828651850fff0a594df9
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl libcurl4 \
    && curl -fsSL "https://github.com/raydeoliveira/glassweave/releases/download/v${GLASSWEAVE_VERSION}/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64.tar.gz" -o /tmp/glassweave.tar.gz \
    && echo "${GLASSWEAVE_LINUX_SHA256}  /tmp/glassweave.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/glassweave.tar.gz -C /tmp \
    && install -m 0755 "/tmp/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64/glassweave" /usr/local/bin/glassweave \
    && rm -rf /tmp/glassweave.tar.gz "/tmp/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64" /var/lib/apt/lists/*
USER nobody
ENTRYPOINT ["glassweave", "mcp"]
