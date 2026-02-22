# User Documentation — Inception

## 1. Overview

This project provides a small web infrastructure composed of three services:

* **NGINX** — HTTPS reverse proxy (public entrypoint)
* **WordPress + php-fpm** — Web application
* **MariaDB** — Database server

All services run inside Docker containers and communicate through a private Docker network.

The website is accessible only through HTTPS on port 443.

---

## 2. Starting the Project

From the root of the project directory, run:

make

This command:

* Builds the Docker images
* Creates required volumes
* Starts all containers

---

## 3. Stopping the Project

To stop all running containers:

make down

To stop and remove containers, volumes, and persistent data:

make fclean

---

## 4. Accessing the Website

The domain must follow this format:

<login>.42.fr

Example:

amersha.42.fr

Before accessing the website, ensure the domain is mapped in /etc/hosts:

sudo sh -c 'echo "127.0.0.1 amersha.42.fr" >> /etc/hosts'

(If accessing from another machine, replace 127.0.0.1 with the VM’s IP address.)

After starting the project, open your browser and navigate to:

[https://amersha.42.fr](https://amersha.42.fr)

---

## 5. Accessing the WordPress Administration Panel

To manage the website:

[https://amersha.42.fr/wp-admin](https://amersha.42.fr/wp-admin)

Use the administrator credentials defined during setup.

---

## 6. Location of Credentials

Credentials are stored locally and are not committed to the repository.

Passwords are located in:

secrets/

Required files:

* db_root_password.txt
* db_password.txt
* wp_admin_password.txt
* wp_user_password.txt

Configuration variables such as database name and usernames are stored in:

srcs/.env

---

## 7. Checking Service Status

To check running containers:

docker ps

To view logs for a specific service:

docker logs nginx
docker logs wordpress
docker logs mariadb

To check Docker volumes:

docker volume ls

---

## 8. Persistent Data Location

All persistent data is stored on the host machine under:

/home/amersha/data/mariadb
/home/amersha/data/wordpress

Database files and WordPress files remain stored there even if containers are recreated.

---

## 9. Services Summary

* NGINX is the only service exposed to the host (port 443).
* WordPress and MariaDB are accessible only inside the Docker network.
* TLS is restricted to version 1.2 and 1.3.
* Containers automatically restart if they stop unexpectedly.

This completes the user documentation for the Inception project.
