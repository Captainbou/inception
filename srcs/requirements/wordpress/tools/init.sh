#!/bin/bash
set -e
i=0
while true; do
    if mysqladmin ping -h mariadb -u ${MARIADB_USER} -p${MARIADB_PASSWORD} --connect-timeout=2; then
        break
    fi
    echo "Waiting for mariadb to be up..."
    if [ $i -eq 60 ]; then
        echo "Error: mariadb is not responding after 60 seconds."
        exit 2
    fi
    i=$((i + 1))
    echo "Attempt $i"
    sleep 1
done


if [ ! -f wp-config.php ]; then
    wp core download --allow-root

    wp config create --dbname=${MARIADB_DATABASE} \
                     --dbuser=${MARIADB_USER} \
                     --dbpass=${MARIADB_PASSWORD} \
                     --dbhost=${MARIADB_HOST}:${MARIADB_PORT} \
                     --allow-root


    wp core install --url=${DOMAIN_NAME} \
                    --title="Inception Project" \
                    --admin_user=${WP_ADMIN_USER} \
                    --admin_password=${WP_ADMIN_PASSWORD} \
                    --admin_email=${WP_ADMIN_USER}@${DOMAIN_NAME} \
                    --allow-root



    wp user create ${WP_USER} ${WP_USER}@${DOMAIN_NAME} \
                   --role=author \
                   --user_pass=${WP_USER_PASSWORD} \
                   --allow-root
fi


chown -R www-data:www-data /var/www/html

exec php-fpm8.2 -F
