# Dockerfile: Appsmith image patched to remove caddy capabilities
FROM appsmith/appsmith-ce:latest

USER root

# Install libcap utilities
RUN apt-get update && apt-get install -y libcap2-bin --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

# Remove Linux capabilities from Caddy binary
RUN if [ -f /opt/caddy/caddy ]; then setcap -r /opt/caddy/caddy || true; fi

# Ensure Caddy binary is executable
RUN chmod +x /opt/caddy/caddy || true

USER 1000
