*This project has been created as part of the 42 curriculum by zbouchra.*

# Inception

## Description
The goal of this project is to broaden knowledge of system administration and DevOps by virtualizing a complete web environment. It involves deploying a multi-container web infrastructure using Docker, where each service runs in a dedicated, isolated container based on Debian Linux. The stack consists of an **NGINX** web server (handling TLS v1.2/v1.3), a **WordPress** application (powered by PHP-FPM), and a **MariaDB** database.

**The Use of Docker and Included Sources**
Docker is used to guarantee environment consistency across different host machines, enforce process isolation, and manage dependencies cleanly. By containerizing each component, the host system remains uncluttered. 

The sources included in this project are:
*   `docker-compose.yml`: The main orchestrator file defining the custom networks, persistent volumes, and service configurations.
*   `Dockerfile`s: Custom, self-written build instructions for the NGINX, WordPress, and MariaDB images.
*   `tools/`: Bash entrypoint scripts used to dynamically configure the services, initialize the database, generate self-signed TLS certificates, and automate the WordPress installation via WP-CLI.
*   `conf/`: Configuration files injected into the containers, including NGINX server blocks and PHP-FPM pool settings.

**Main Design Choices**
*   **PID 1 Compliance (Process Isolation):** Each container is strictly limited to a single running service. The `exec` command is used in all entrypoint scripts to replace the bash shell with the main daemon (e.g., `exec nginx -g "daemon off;"`), ensuring that Docker's `SIGTERM` signals are handled correctly for graceful shutdowns.
*   **Automated Runtime Provisioning:** Instead of relying on manual web-based setup steps, WordPress and the database users are fully provisioned at runtime using automated scripts and environment variables.
*   **Fail-Fast Initialization:** The entrypoint scripts use `set -e` and custom timeout loops to prevent dependent containers (like WordPress) from crashing while waiting for the database to boot.

**Technical Comparisons**
*   **Virtual Machines vs Docker:** Virtual Machines (VMs) virtualize the entire physical hardware stack and run a complete guest operating system via a hypervisor, making them resource-intensive. Docker only virtualizes the operating system layer; containers share the host's kernel but maintain an isolated userland (filesystem and utilities). This makes Docker containers significantly lighter, faster to boot, and highly portable.
*   **Secrets vs Environment Variables:** Environment variables are injected at runtime but can be exposed via `docker inspect` or application crash logs. Docker Secrets are a more secure mechanism for handling sensitive data (like database passwords); they encrypt the data and mount it into the container as an in-memory file (`tmpfs`), ensuring the plaintext secret is never written to disk.
*   **Docker Network vs Host Network:** A custom Docker bridge network isolates the containers from the outside world while allowing them to communicate securely using internal DNS resolution (e.g., WordPress connecting to `mariadb:3306`). The Host network binds a container directly to the host machine's network interface, removing this isolation and negating the security and port-conflict protections Docker provides.
*   **Docker Volumes vs Bind Mounts:** Docker Volumes are fully managed by Docker and stored in a protected area of the host filesystem. They are the preferred, safer mechanism for persistent database and application data. Bind Mounts map a specific, absolute path from the host machine directly into the container. While useful for local development, they are heavily dependent on the host's specific directory structure and file permissions.

## Instructions

### Prerequisites
1. Ensure **Docker**, **Docker Compose**, and **Make** are installed on your system.
2. You must map the project domain to your local loopback address. Open your `/etc/hosts` file (requires `sudo`) and add:
   ```text
   127.0.0.1 zbouchra.42.fr
   ```

### Compilation, Installation, and Execution
This project is managed entirely via the provided `Makefile` at the root of the repository.

To automatically create the required host data directories (`/home/zbouchra/data/wordpress` and `/home/zbouchra/data/mariadb`), build the Docker images, and start the infrastructure in the background, run:
```bash
make
```

Once the containers are running, the application is accessible via HTTPS:
*   **Website:** `https://zbouchra.42.fr`
*   **Admin Panel:** `https://zbouchra.42.fr/wp-admin`

### Management Commands
*   `make up`: Starts the existing containers in the background.
*   `make down`: Stops the containers and removes the Docker network.
*   `make clean`: Stops the containers and removes the Docker volumes.
*   `make fclean`: Executes a clean, removes all project images, and permanently deletes all persistent data from the host machine's data directories.
*   `make re`: Performs a full reset (`fclean`) followed by a fresh build (`all`).

## Resources

### References
*   [Docker Documentation](https://docs.docker.com/)
*   [NGINX Official Documentation](https://nginx.org/en/docs/)
*   [MariaDB Knowledge Base](https://mariadb.com/kb/en/)
*   [WP-CLI Commands Documentation](https://developer.wordpress.org/cli/commands/)

### AI Usage
Artificial Intelligence (LLM) was utilized as an educational resource and debugging tool during the development of this project. Specifically, it was used to:
*   Clarify the underlying mechanics of Docker's PID 1 signal handling and the critical necessity of using the `exec` command within bash entrypoints to prevent zombie processes.
*   Debug the FastCGI TCP communication (`fastcgi_pass`) between the isolated NGINX and PHP-FPM containers.
 