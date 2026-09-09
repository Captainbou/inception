# Developer Documentation

This document provides technical instructions for setting up, building, and managing the Inception infrastructure from a developer's perspective, fully integrating the custom Makefile.

## 1. Setting Up the Environment from Scratch

### Prerequisites
*   **Docker & Docker Compose:** Must be installed on your host machine.
*   **Make:** Required to run the automation scripts.
*   **Domain Routing:** You must map the project domain to your local loopback address. Open `/etc/hosts` (requires `sudo`) and add the following line:
    ```text
    127.0.0.1 zbouchra.42.fr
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
The deployment is orchestrated using the `Makefile` located at the root of the repository. The `Makefile` automatically handles the creation of host data directories before launching Docker Compose.

*   **Initial Build and Start:** 
    ```bash
    make
    ```
    This creates `/home/zbouchra/data/wordpress` and `/home/zbouchra/data/mariadb`, builds the custom images, and starts the containers in detached mode (`up -d --build`).

*   **Clean Stop:**
    ```bash
    make down
    ```
    This stops the containers and removes the network, but preserves your data volumes.

*   **Full Reset (Wipe everything):**
    ```bash
    make fclean
    ```
    This stops all containers, removes images and volumes, and permanently deletes all data inside `/home/zbouchra/data/`.

## 3. Managing Containers and Volumes

You can use the custom `Makefile` targets to manage the stack lifecycle:

| Command | Action |
| :--- | :--- |
| `make up` | Starts the containers without rebuilding the images. |
| `make clean` | Stops the containers and removes Docker volumes (`down -v`). |
| `make re` | Performs a full reset (`fclean`) followed by a fresh deployment (`all`). |
| `make prune` | Runs a forced system-wide Docker prune (`docker system prune -a -f`). |
| `make rmi` | Forcefully removes all Docker images on the host. |
| `make rmc` | Forcefully removes all Docker containers on the host. |
| `make ps` | Lists all existing Docker containers. |

To execute commands directly inside a running container (e.g., to inspect configurations):
```bash
docker exec -it nginx bash
```

## 4. Data Storage and Persistence

By design, Docker containers are ephemeral; any data written inside them is lost when the container is removed. To ensure database records and website files persist across container rebuilds, this project utilizes **Docker Volumes (Bind Mounts)** mapped to absolute paths on the host machine.

*   **Database Persistence:** MariaDB stores its raw data files in `/var/lib/mysql` inside the container. This is bound to the host directory `/home/zbouchra/data/mariadb`.
*   **Web Files Persistence:** WordPress core files and user uploads are stored in `/var/www/html` inside the container. This is bound to the host directory `/home/zbouchra/data/wordpress`.

*(Note: The `make` command ensures these host directories exist prior to starting the containers, preventing Docker from creating them as `root` and causing permission errors).*