
# Marafis Open WebUI image
# Based on the official Open WebUI slim image.

ARG OPEN_WEBUI_VERSION=0.14.0

FROM ghcr.io/open-webui/open-webui:v${OPEN_WEBUI_VERSION}-slim

# Prepare writable directories for the non-root runtime identity.
USER root:root

ENV HOME=/home/webui \
    DATA_DIR=/app/backend/data \
    WEBUI_SECRET_KEY_FILE=/run/secrets/webui_secret_key

RUN mkdir -p /home/webui /app/backend/data \
    && chown -R 1000:1000 /home/webui /app/backend/data \
    && chown -R 1000:1000 /app/backend/open_webui/static

# Run Open WebUI without root privileges.
USER 1000:1000
