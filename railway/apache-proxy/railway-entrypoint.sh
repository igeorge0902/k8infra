#!/bin/sh
set -eu

PORT="${PORT:-8080}"
case "$PORT" in
  ''|*[!0-9]*)
    echo "PORT must be a numeric TCP port; received: $PORT" >&2
    exit 1
    ;;
esac

# Railway supplies PORT; Apache's stock image listens on port 80.
sed -i "s/^Listen 80$/Listen $PORT/" /usr/local/apache2/conf/httpd.conf

if ! grep -q '^Include conf/extra/proxy.conf$' /usr/local/apache2/conf/httpd.conf; then
  printf '\nInclude conf/extra/proxy.conf\n' >> /usr/local/apache2/conf/httpd.conf
fi

exec "$@"
