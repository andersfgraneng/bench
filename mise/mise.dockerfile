# syntax=docker/dockerfile:1
# The static (musl) release binary, checked against the release's SHASUMS256.txt.
FROM --platform=$BUILDPLATFORM alpine:3.22 AS download
ARG TARGETARCH
ARG MISE_VERSION
RUN set -eux; \
    case "$TARGETARCH" in \
      amd64) arch=x64 ;; \
      arm64) arch=arm64 ;; \
      *) echo "unsupported architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    asset="mise-v${MISE_VERSION}-linux-${arch}-musl"; \
    base="https://github.com/jdx/mise/releases/download/v${MISE_VERSION}"; \
    cd /tmp; \
    wget -q "$base/$asset"; \
    wget -q "$base/SHASUMS256.txt"; \
    grep -E " (\./)?$asset\$" SHASUMS256.txt | sed 's| \./| |' | sha256sum -c -; \
    mkdir -p /out/usr/local/bin; \
    install -m 0755 "$asset" /out/usr/local/bin/mise

FROM scratch
COPY --from=download /out /
# Fallback for processes that don't read /etc/sandbox-persistent.sh; the
# kit's startup hook puts the shims first for bash.
ENV PATH="/home/agent/.local/share/mise/shims:$PATH"
