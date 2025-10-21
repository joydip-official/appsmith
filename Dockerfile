FROM appsmith/appsmith-ce:latest

USER root

RUN apt-get update && apt-get install -y libcap2-bin --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

RUN if [ -f /opt/caddy/caddy ]; then setcap -r /opt/caddy/caddy || true; fi
RUN chmod +x /opt/caddy/caddy || true

USER 1000
