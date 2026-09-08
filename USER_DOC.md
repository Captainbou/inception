# User Documentation

This document explains how to operate, manage, and monitor the Inception web infrastructure. 

## 1. Services Provided by the Stack
This infrastructure automatically deploys a fully functional, secure web environment consisting of three main services:
*   **NGINX (Web Server):** The front-facing server that handles incoming web traffic. It only accepts secure HTTPS connections (TLS v1.2/v1.3) and routes requests for dynamic content to WordPress.
*   **WordPress (Application):** The Content Management System (CMS) where you can build your website, publish posts, and manage content. It is powered by PHP-FPM.
*   **MariaDB (Database):** The secure backend database where all WordPress data (users, posts, settings) is stored.

## 2. Starting and Stopping the Project
The project is managed via a `Makefile` at the root of the repository.

*   **To start the project:** Open a terminal in the root directory and run:
    ```bash
    make
    ```
    This will build the necessary infrastructure and start all services in the background.
*   **To stop the project:** When you are done, you can safely shut down the services without losing your data by running:
    ```bash
    make down
    ```

## 3. Accessing the Website and Administration Panel
Before accessing the site, ensure your machine routes the domain locally (see DEV_DOC.md for `/etc/hosts` setup).

*   **Public Website:** Open your web browser and navigate to `https://zbouchra.42.fr`. Note: Because the TLS certificate is self-signed, your browser may show a security warning. You can safely click "Advanced" and proceed.
*   **Administration Panel:** To log in and manage the site, navigate to `https://zbouchra.42.fr/wp-admin`.

## 4. Locating and Managing Credentials
All sensitive credentials (database passwords, admin usernames, etc.) are centralized in a hidden environment file named `.env` located in the `srcs/` directory.

*   To change a password or username, you must edit the `.env` file *before* the first time you build the project.
*   If you need to view the current credentials to log into the WordPress admin panel, simply open `srcs/.env` in a text editor and look for the `WP_ADMIN_USER` and `WP_ADMIN_PASSWORD` variables.

## 5. Checking that Services are Running Correctly
You can monitor the health of your infrastructure using Docker commands:

*   **Check running containers:** 
    ```bash
    docker ps
    ```
    You should see three containers listed (nginx, wordpress, mariadb), all with a status of "Up".
*   **View real-time logs:** If a service is behaving unexpectedly, you can view its logs. For example, to check the web server logs:
    ```bash
    docker logs nginx
    ```
    To check the database logs:
    ```bash
    docker logs mariadb
    ```