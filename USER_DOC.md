# User Documentation

This document explains how to operate, manage, and monitor the Inception web infrastructure in clear and simple terms.

## 1. Services Provided by the Stack
This stack automatically deploys a fully functional, secure web environment consisting of three core services:
*   **NGINX (Web Server):** The front-facing server that handles incoming web traffic. It only accepts secure HTTPS connections and routes requests to the application.
*   **WordPress (Application):** The Content Management System (CMS) where you can build your website, publish posts, and manage content. 
*   **MariaDB (Database):** The secure backend database where all website data, user accounts, and settings are stored.

## 2. Starting and Stopping the Project
The project is managed via a `Makefile` at the root of the repository.

*   **To start the project:** Open a terminal in the root directory and run:
    ```bash
    make
    ```
    This will automatically set up the required folders and start all services in the background.
*   **To stop the project:** When you are done, you can safely shut down the services without losing your data by running:
    ```bash
    make down
    ```

## 3. Accessing the Website and Administration Panel
*   **Public Website:** Open your web browser and navigate to `https://zbouchra.42.fr`. 
    *(Note: Because the security certificate is self-signed, your browser may show a security warning. You can safely click "Advanced" and proceed to the site).*
*   **Administration Panel:** To log in and manage the site content, navigate to `https://zbouchra.42.fr/wp-admin`.

## 4. Locating and Managing Credentials
All sensitive credentials (database passwords, WordPress admin usernames, etc.) are centralized in a hidden configuration file named `.env` located in the `srcs/` directory.

*   To change a password or username, you must edit the `.env` file *before* you build the project for the first time.
*   If you need to view the current credentials to log into the WordPress admin panel, open `srcs/.env` in a text editor and look for the variables `WP_ADMIN_USER` and `WP_ADMIN_PASSWORD`.

## 5. Checking that Services are Running Correctly
You can monitor the health of your infrastructure using the provided Makefile or standard Docker commands:

*   **Check running containers:** 
    ```bash
    make ps
    ```
    You should see three containers listed (nginx, wordpress, mariadb), all with a status of "Up".
*   **View real-time logs:** If the website is not loading, you can check the specific service logs to see what went wrong:
    ```bash
    docker logs nginx
    docker logs wordpress
    docker logs mariadb
    ```