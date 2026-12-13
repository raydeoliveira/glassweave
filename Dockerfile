FROM debian:bookworm-slim
ARG GLASSWEAVE_VERSION=0.2.2
ARG GLASSWEAVE_LINUX_SHA256=78929fcd7351d1678407bd6af803591745293eb4387c401b8e3f5b4ec1f12ba4
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl libcurl4 \
    && curl -fsSL "https://github.com/raydeoliveira/glassweave/releases/download/v${GLASSWEAVE_VERSION}/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64.tar.gz" -o /tmp/glassweave.tar.gz \
    && echo "${GLASSWEAVE_LINUX_SHA256}  /tmp/glassweave.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/glassweave.tar.gz -C /tmp \
    && install -m 0755 "/tmp/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64/glassweave" /usr/local/bin/glassweave \
    && rm -rf /tmp/glassweave.tar.gz "/tmp/glassweave-${GLASSWEAVE_VERSION}-linux-x86_64" /var/lib/apt/lists/*
USER nobody
ENTRYPOINT ["glassweave", "mcp"]
