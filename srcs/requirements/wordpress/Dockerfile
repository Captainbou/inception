FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    curl \
    ca-certificates \
    default-mysql-client \
    && rm -rf /var/lib/apt/lists/*


RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

# RUN sed -i 's/listen = \/run\/php\/php8.2-fpm.sock/listen = 9000/g' /etc/php/8.2/fpm/pool.d/www.conf
COPY conf/www.cnf /etc/php/8.2/fpm/pool.d/www.conf
RUN mkdir -p /run/php

COPY tools/init.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/init.sh

WORKDIR /var/www/html

ENTRYPOINT ["init.sh"]
