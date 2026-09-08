#!/bin/bash
set -e
if [ ! -f "/etc/nginx/ssl/nginx.crt" ]; then
    mkdir -p /etc/nginx/ssl/
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl/nginx.key -out /etc/nginx/ssl/nginx.crt -subj "/CN=zbouchra.42.fr"
fi
echo "Starting nginx..."
exec nginx -g "daemon off;"