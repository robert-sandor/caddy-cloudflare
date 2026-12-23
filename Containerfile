FROM --platform=$BUILDPLATFORM docker.io/library/caddy:2.11.9-builder AS builder

ARG TARGETARCH

RUN GOARCH=$TARGETARCH xcaddy build \
    --with github.com/caddy-dns/cloudflare@v0.2.4

FROM docker.io/library/caddy:2.11.9

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
