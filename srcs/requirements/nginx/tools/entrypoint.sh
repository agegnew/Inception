#!/bin/bash
set -e

CERT_PATH="/etc/nginx/ssl/${DOMAIN_NAME}.crt"
KEY_PATH="/etc/nginx/ssl/${DOMAIN_NAME}.key"

# Build final nginx config from template (env expansion)
envsubst '$DOMAIN_NAME' < /etc/nginx/conf.d/default.conf.template > /etc/nginx/conf.d/default.conf

# Generate self-signed certificate if missing
if [ ! -f "$CERT_PATH" ] || [ ! -f "$KEY_PATH" ]; then
  openssl req -x509 -nodes -newkey rsa:4096 -days 365 \
    -subj "/C=AE/ST=AbuDhabi/L=AbuDhabi/O=42/OU=Inception/CN=${DOMAIN_NAME}" \
    -keyout "$KEY_PATH" \
    -out "$CERT_PATH"
fi

exec "$@"