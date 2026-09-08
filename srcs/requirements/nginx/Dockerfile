FROM debian:bookworm
RUN apt-get update && apt-get install --no-install-recommends -y openssl curl nginx && \
    rm -rf /var/lib/apt/lists/*
COPY tools/init_nginx.sh /usr/local/bin/init_nginx.sh
RUN chmod +x /usr/local/bin/init_nginx.sh
COPY conf/mynginx.conf /etc/nginx/conf.d/default.conf
ENTRYPOINT [ "init_nginx.sh" ]