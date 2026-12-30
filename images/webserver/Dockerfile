ARG CADDY_VERSION=2.11.9

FROM caddy:${CADDY_VERSION}-builder@sha256:409a9e515de42fb07fda78ac23b0c37f75d6a039858c399cad3de5c1c97eeeeb AS builder

RUN xcaddy build ${CADDY_VERSION} \
    # DNS management with Caddy (v0.2.4)
    --with github.com/caddy-dns/cloudflare@a8737d095ad5a48ca031cea6ab704057dbc2d250 \
    # DNS management with deSEC (v1.1.1)
    --with github.com/caddy-dns/desec@07e5120fca96e9e964fa5e578dedf580d07cdd53 \
    # A dependency for the Crowdsec bouncer (Not tagged)
    --with github.com/caddyserver/transform-encoder@aa38ba9fac31e96fb304fb2736b560c2c98eacc1 \
    # Bouncer with Crowdsec (v0.15.2)
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@e9d2bdeb4832a356f431db0f8cd5fdae94ec544b \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@e9d2bdeb4832a356f431db0f8cd5fdae94ec544b \
    # A plugin to declare routes directly from Docker labels (v2.13.1)
    --with github.com/lucaslorentz/caddy-docker-proxy/v2@2434d713b4906d12f3379ecb8a584e0ef97e6039 \
    # Layer 4 support (v0.13.0)
    --with github.com/mholt/caddy-l4/modules/l4proxy@eafc300ef23bcb2a28cc329a18e1e98bcd2b7cee \
    --with github.com/mholt/caddy-l4/modules/l4tls@eafc300ef23bcb2a28cc329a18e1e98bcd2b7cee \
    --with github.com/mholt/caddy-l4/modules/l4proxyprotocol@eafc300ef23bcb2a28cc329a18e1e98bcd2b7cee \
    # Provides the Cloudflare IPs for proxy trust and real IP rewrite
    # No care for a specific version
    --with github.com/WeidiDeng/caddy-cloudflare-ip@f53b62aa13cb7ad79c8b47aacc3f2f03989b67e5

FROM caddy:${CADDY_VERSION}-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0

# OpenContainer labels
# https://specs.opencontainers.org/image-spec/annotations/
LABEL org.opencontainers.image.authors="Sutaai"
LABEL org.opencontainers.image.url="https://github.com/Sutaai/deploy"
LABEL org.opencontainers.image.source="https://github.com/Sutaai/deploy"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.title="webserver"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
