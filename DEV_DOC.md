# Developer Documentation

This document provides technical instructions for setting up, building, and managing the Inception infrastructure from a developer's perspective.

## 1. Setting Up the Environment from Scratch

### Prerequisites
*   **Docker & Docker Compose:** Must be installed on your host machine.
*   **Make:** Required to run the automation scripts.
*   **Domain Routing:** You must map the project domain to your local loopback address. Open `/etc/hosts` (requires `sudo`) and add the following line:
    ```text
    127.0.0.1 zbouchra.42.fr
    ```
*   **Data Directories:** The 42 Inception project requires host-mounted volumes. Create the required directories on your host machine:
    ```bash
    mkdir -p /home/zbouchra/data/mariadb
    mkdir -p /home/zbouchra/data/wordpress
    ```

### Configuration Files and Secrets
The infrastructure relies on a `.env` file to securely inject variables into the containers without hardcoding them in the repository. 
Create a `.env` file in the `srcs/` directory containing the following template:

```env
# Database Settings
MARIADB_DATABASE=wordpress_db
MARIADB_USER=wp_user
MARIADB_PASSWORD=your_secure_db_password
MARIADB_ROOT_PASSWORD=your_secure_root_password
MARIADB_HOST=mariadb
MARIADB_PORT=3306

# WordPress Settings
DOMAIN_NAME=zbouchra.42.fr
WP_ADMIN_USER=zbouchra_admin
WP_ADMIN_PASSWORD=your_admin_password
WP_USER=zbouchra_author
WP_USER_PASSWORD=your_author_password
```

## 2. Building and Launching the Project
The deployment is orchestrated using the provided `Makefile` which wraps Docker Compose commands.

*   **Build and Start:** 
    ```bash
    make
    # OR
    make up
    ```
    This executes `docker compose -f srcs/docker-compose.yml up -d --build`, compiling the custom Dockerfiles and starting the network.

*   **Clean Stop:**
    ```bash
    make down
    ```
    This stops the containers and removes the network, but preserves your data volumes.

*   **Full Reset (Wipe everything):**
    ```bash
    make fclean
    ```
    This stops all containers, removes them, and deletes all images and persistent volumes.

## 3. Managing Containers and Volumes

Use the following commands to debug and manage the active stack:

*   **Enter a running container:** To get a shell inside a container for debugging (e.g., checking NGINX configurations):
    ```bash
    docker exec -it nginx bash
    # Note: Use 'sh' instead of 'bash' if the container is Alpine-based.
    ```
*   **List all active volumes:**
    ```bash
    docker volume ls
    ```
*   **Inspect a specific volume:**
    ```bash
    docker volume inspect mariadb_data
    ```

## 4. Data Storage and Persistence

By design, Docker containers are ephemeral; any data written inside them is lost when the container is removed. To ensure database records and website files persist across reboots, this project utilizes **Docker Volumes** bound to specific host directories.

*   **Database Persistence:** MariaDB stores its raw data files in `/var/lib/mysql` inside the container. This path is mounted to the host directory `/home/zbouchra/data/mariadb`. 
*   **Web Files Persistence:** WordPress downloads its core files and saves user uploads (images, themes) in `/var/www/html` inside the container. This path is mounted to the host directory `/home/zbouchra/data/wordpress`.

Because these directories exist safely on the host machine, you can destroy, rebuild, and update your containers without ever losing your website's content or database state.