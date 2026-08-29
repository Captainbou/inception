#!/bin/bash

# Start the service temporarily in the background to set it up
service mariadb start
sleep 5

# Create the database and user using environment variables
mysql -e "CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;"
mysql -e "CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';"
mysql -e "GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%';"

# Secure the root user
mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';"
mysql -e "FLUSH PRIVILEGES;"

# Shutdown the temporary background service using the new root password
mysqladmin -u root -p${MYSQL_ROOT_PASSWORD} shutdown

# Execute MariaDB in the foreground to replace the shell as PID 1
exec mysqld_safe