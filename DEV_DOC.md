# Developer Documentation — Inception

## 1. Overview

This project deploys a small infrastructure using Docker Compose inside a Virtual Machine.

The stack includes:

* NGINX (HTTPS only, TLSv1.2 / TLSv1.3)
* WordPress + php-fpm (without nginx)
* MariaDB (without nginx)
* A dedicated Docker bridge network
* Two Docker named volumes for persistent storage

Each service runs inside its own container and is built from a custom Dockerfile based on Debian (no prebuilt service images are used except the base OS).

---

## 2. Prerequisites

The project must be executed inside a Linux Virtual Machine.

Required software:

* Docker Engine
* Docker Compose (plugin version)
* sudo privileges

Verify installation:

docker --version
docker compose version

---

## 3. Domain Configuration

The domain must follow this format:

<login>.42.fr

Example:

amersha.42.fr

Add the domain to /etc/hosts:

sudo sh -c 'echo "127.0.0.1 amersha.42.fr" >> /etc/hosts'

If accessing from another machine, replace 127.0.0.1 with the VM’s IP address.

---

## 4. Environment Configuration

Environment variables are defined in:

srcs/.env

This file must:

* Be located in the same directory as docker-compose.yml
* Contain only non-sensitive configuration values
* Not contain passwords

Passwords are stored using Docker secrets in:

secrets/

Required secret files:

* db_root_password.txt
* db_password.txt
* wp_admin_password.txt
* wp_user_password.txt

These files must not be committed to git.

---

## 5. Persistent Storage

The project uses Docker named volumes.

Volumes are configured to store data inside:

/home/amersha/data/mariadb
/home/amersha/data/wordpress

Create these directories before running the project:

sudo mkdir -p /home/amersha/data/mariadb
sudo mkdir -p /home/amersha/data/wordpress

Data persists even if containers are removed.

Bind mounts are not used directly inside services. Named volumes are used with driver options to control storage location.

---

## 6. Docker Network

A custom bridge network is defined in docker-compose with driver: bridge.

Rules respected:

* No network: host
* No deprecated links
* All services communicate through the internal Docker network

---

## 7. Service Architecture

### MariaDB

* Built from Debian
* No nginx installed
* Initializes database if empty
* Creates database and user from environment variables
* Uses Docker secrets for passwords
* Not exposed to host

### WordPress (php-fpm)

* Built from Debian
* Installs php-fpm and required extensions
* No nginx installed
* Uses wp-cli for automated setup
* Connects to MariaDB via Docker network
* Not exposed to host

### NGINX

* Built from Debian
* Only public entrypoint
* Exposes port 443 only
* TLS restricted to v1.2 and v1.3
* Forwards PHP requests to wordpress container
* No database or PHP installed

---

## 8. TLS Configuration

NGINX is configured to:

* Accept only TLSv1.2 and TLSv1.3
* Disable older protocols
* Listen only on port 443
* Serve HTTPS exclusively

Port 80 is not exposed.

---

## 9. Build and Launch

From the project root:

make

This command:

* Creates required host directories
* Builds Docker images
* Starts containers

Stop containers:

make down

Remove containers and volumes:

make fclean

---

## 10. Useful Commands

Check running containers:

docker ps

View logs:

docker logs nginx
docker logs wordpress
docker logs mariadb

List volumes:

docker volume ls

Inspect network:

docker network inspect inception

---

## 11. Compliance Summary

This project respects the mandatory subject requirements:

* Executed inside a Virtual Machine
* Uses docker-compose
* One container per service
* Custom Dockerfiles (no prebuilt service images)
* No latest tags
* No passwords inside Dockerfiles
* Uses .env file
* Uses Docker secrets
* Uses named volumes
* Volumes store data inside /home/amersha/data
* Custom Docker network
* No host networking
* No infinite loops in containers
* NGINX is the only exposed entrypoint
* Port 443 only
* TLSv1.2 / TLSv1.3 only
* Containers configured with restart policy
