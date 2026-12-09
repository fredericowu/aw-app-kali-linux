#!/bin/bash
# Selkies sends `content-security-policy: frame-ancestors 'self'`, which blocks
# the workspace UI (different origin) from iframing the desktop. When the
# frame_ancestors config is empty, allow exactly this workspace's UI origin:
# AW_APP_URL is https://<app>.app.<ws-host>, the UI is https://<ws-host>.
set -e
[ -n "${SELKIES_FRAME_ANCESTORS:-}" ] && exit 0
[ -n "${AW_APP_URL:-}" ] || exit 0
ui="https://${AW_APP_URL#https://*.app.}"
printf "'self',%s" "$ui" > /run/s6/container_environment/SELKIES_FRAME_ANCESTORS
