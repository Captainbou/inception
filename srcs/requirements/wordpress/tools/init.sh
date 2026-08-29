#!/bin/bash

# Wait until MariaDB is fully booted and accepting connections over the network
while ! mysqladmin ping -h mariadb -u ${MYSQL_USER} -p${MYSQL_PASSWORD} --silent; do
    sleep 2
done

# Download and configure WordPress only if it hasn't been installed yet
if [ ! -f wp-config.php ]; then
    wp core download --allow-root

    wp config create --dbname=${MYSQL_DATABASE} \
                     --dbuser=${MYSQL_USER} \
                     --dbpass=${MYSQL_PASSWORD} \
                     --dbhost=mariadb \
                     --allow-root

    # Install the core WordPress site and create the Administrator user
    wp core install --url=${DOMAIN_NAME} \
                    --title="Inception Project" \
                    --admin_user=${WP_ADMIN_USER} \
                    --admin_password=${WP_ADMIN_PASSWORD} \
                    --admin_email=zaka@${DOMAIN_NAME} \
                    --allow-root

    # Create the second required user
    wp user create ${WP_USER} user2@${DOMAIN_NAME} \
                   --role=author \
                   --user_pass=${WP_USER_PASSWORD} \
                   --allow-root
fi

# Set proper permissions for the web server to read the files
chown -R www-data:www-data /var/www/html

# Start PHP-FPM in the foreground
exec php-fpm8.2 -F