*This project has been created as part of the 42 curriculum by zbouchra.*

# Inception

## Description
This project introduces system administration and DevOps by deploying a multi-container web infrastructure using Docker. The goal is to broaden knowledge of system administration by virtualizing a complete web environment. 

The infrastructure is composed of separate containers for **NGINX** (TLS v1.2/v1.3 web server), **WordPress** (configured with PHP-FPM), and **MariaDB**, all running on a lightweight Alpine or Debian base image.

### Docker and Included Sources
Docker is utilized to guarantee environment consistency, isolate processes, and manage dependencies without cluttering the host system. The sources included in this repository contain:
- `docker-compose.yml`: The orchestrator file defining networks, volumes, and service dependencies.
- `Dockerfile`s: Custom build instructions for each service (NGINX, WordPress, MariaDB).
- `tools/`: Custom bash entrypoint scripts that handle dynamic configuration, database initialization, TLS certificate generation, and WP-CLI automation.
- `conf/`: Configuration files for NGINX server blocks and PHP-FPM pools.

### Main Design Choices
- **Process Isolation**: Each container runs a single service (PID 1 rule). `exec` is used in all entrypoint scripts to ensure system signals (like `SIGTERM`) are handled correctly.
- **Fail-Fast Initialization**: Entrypoint scripts employ strict shell rules (`set -e`) and custom wait-loops to prevent dependent containers (like WordPress) from crashing if MariaDB is still initializing.
- **Automated Provisioning**: WordPress is completely provisioned at runtime using WP-CLI, bypassing the manual web setup.

### Technical Comparisons

**Virtual Machines vs Docker**
Virtual Machines (VMs) virtualize the entire physical hardware stack, running a complete guest operating system via a Hypervisor. This makes them heavy and resource-intensive. Docker virtualizes the operating system layer; containers share the host's OS kernel but maintain their own isolated userland (filesystem, utilities). This makes containers lightweight, fast to boot, and highly portable.

**Secrets vs Environment Variables**
Environment variables are injected into a container at runtime and are often visible to the application, in `docker inspect`, and sometimes in crash logs. Docker Secrets provide a more secure mechanism by encrypting sensitive data (like database passwords) at rest and in transit, mounting them as in-memory files (`tmpfs`) inside the container so they are never written to disk.

**Docker Network vs Host Network**
A Docker network (like a custom bridge network) isolates containers from the outside world while allowing them to communicate securely using internal DNS resolution (e.g., WordPress connecting to MariaDB via the hostname `mariadb`). The Host network removes this isolation, binding the container's network stack directly to the host's interfaces, which negates the security and port-mapping benefits of Docker.

**Docker Volumes vs Bind Mounts**
Docker Volumes are fully managed by Docker and stored in a protected area of the host filesystem (`/var/lib/docker/volumes`). They are the preferred mechanism for persistent data (like the MariaDB database and WordPress files). Bind Mounts map a specific, absolute path from the host machine into the container. While useful for live code development, bind mounts depend heavily on the host's specific directory structure and permissions.

## Instructions

### Prerequisites
- Docker and Docker Compose installed.
- Map the local loopback address to the project domain in your host's `/etc/hosts` file:
  ```text
  127.0.0.1 zbouchra.42.fr
  ```

### Compilation and Execution
To build the images and start the infrastructure in the background, navigate to the `srcs/` directory and run:

```bash
docker compose up -d --build
```
*you can also simply run `make` in the root repository*

### Access
Once the containers are up, the site is accessible via HTTPS:
- **WordPress Site**: `https://zbouchra.42.fr`

### Teardown
To stop and remove the containers, networks, and clean up resources:
```bash
docker compose down
```

## Resources
### Documentation
- [Docker Documentation](https://docs.docker.com/)
- [NGINX Official Documentation](https://nginx.org/en/docs/)
- [MariaDB Knowledge Base](https://mariadb.com/kb/en/)
- [WP-CLI Documentation](https://developer.wordpress.org/cli/commands/)

### AI Usage
Artificial Intelligence (LLMs) was used as a learning and debugging assistant during this project. Specifically, it was used to:
- Understand the underlying mechanics of Docker's PID 1 signal handling and the necessity of the `exec` command in bash entrypoints.
- Debug FastCGI TCP communication (`fastcgi_pass`) between the NGINX and PHP-FPM containers.
