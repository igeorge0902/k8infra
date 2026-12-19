FROM httpd:2.4-alpine

# Enable the reverse-proxy modules used by the Kubernetes Apache configuration.
RUN sed -i \
    -e 's/^#LoadModule proxy_module /LoadModule proxy_module /' \
    -e 's/^#LoadModule proxy_http_module /LoadModule proxy_http_module /' \
    -e 's/^#LoadModule proxy_wstunnel_module /LoadModule proxy_wstunnel_module /' \
    -e 's/^#LoadModule headers_module /LoadModule headers_module /' \
    /usr/local/apache2/conf/httpd.conf

COPY proxy.conf /usr/local/apache2/conf/extra/proxy.conf
COPY railway-entrypoint.sh /usr/local/bin/railway-entrypoint

RUN chmod +x /usr/local/bin/railway-entrypoint

ENTRYPOINT ["/usr/local/bin/railway-entrypoint"]
CMD ["httpd-foreground"]
