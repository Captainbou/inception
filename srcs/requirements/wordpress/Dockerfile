FROM debian:bookworm

# Install PHP, PHP-MySQL, curl (for WP-CLI), and the MySQL client
RUN apt-get update && apt-get install -y \
    php-fpm \
    php-mysql \
    curl \
    default-mysql-client \
    && rm -rf /var/lib/apt/lists/*

# Download and install WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

# Configure PHP-FPM to listen on TCP port 9000 instead of a Unix socket
RUN sed -i 's/listen = \/run\/php\/php8.2-fpm.sock/listen = 9000/g' /etc/php/8.2/fpm/pool.d/www.conf

# PHP-FPM requires this directory to exist to store its PID file
RUN mkdir -p /run/php

# Copy the initialization script
COPY tools/init.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/init.sh

EXPOSE 9000

# Set the working directory to the shared volume mount point
WORKDIR /var/www/html

ENTRYPOINT ["/usr/local/bin/init.sh"]