*This project has been created as part of the 42 curriculum by amersha.*

# Inception

## 1. Description

Inception is a system administration project that deploys a small web infrastructure using Docker and Docker Compose inside a Virtual Machine.

The infrastructure is composed of three services:

* **NGINX** (HTTPS only, TLSv1.2 / TLSv1.3)
* **WordPress + php-fpm** (without nginx)
* **MariaDB** (without nginx)

Each service runs in its own dedicated container and is built from a custom Dockerfile using Debian as the base image.

The stack uses:

* A custom Docker bridge network for internal communication
* Two Docker named volumes for persistent storage
* Docker secrets for password management
* An `.env` file for configuration variables

NGINX is the only exposed entrypoint and listens exclusively on port 443.

---

## 2. Project Structure

```
Inception/
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
├── secrets/
└── srcs/
    ├── .env
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        ├── nginx/
        └── wordpress/
```

All service configurations and Dockerfiles are located inside `srcs/requirements/`.

---

## 3. How to Run the Project

### 1) Configure Domain

The domain must follow this format:

<login>.42.fr

Example:

amersha.42.fr

Add it to `/etc/hosts`:

sudo sh -c 'echo "127.0.0.1 amersha.42.fr" >> /etc/hosts'

If accessing from another machine, replace `127.0.0.1` with the VM’s IP address.

---

### 2) Create Required Directories

sudo mkdir -p /home/amersha/data/mariadb
sudo mkdir -p /home/amersha/data/wordpress

---

### 3) Create Secret Files

Inside the `secrets/` folder, create:

* db_root_password.txt
* db_password.txt
* wp_admin_password.txt
* wp_user_password.txt

These files must contain only the password value and must not be committed to git.

---

### 4) Build and Start

From the project root:

make

Stop the project:

make down

Remove containers and volumes:

make fclean

---

## 4. Accessing the Website

After the containers are running, open:

[https://amersha.42.fr](https://amersha.42.fr)

WordPress administration panel:

[https://amersha.42.fr/wp-admin](https://amersha.42.fr/wp-admin)

---

## 5. Technical Design Choices

### Virtual Machines vs Docker

A Virtual Machine virtualizes an entire operating system, providing full system isolation but consuming more resources.

Docker virtualizes at the process level, sharing the host kernel. It is lighter, faster to start, and ideal for service-based architectures.

This project runs inside a VM but uses Docker to isolate services efficiently.

---

### Secrets vs Environment Variables

Environment variables are useful for configuration but may expose sensitive data.

Docker secrets are used to securely inject passwords into containers without storing them in images or committing them to the repository.

This project uses:

* `.env` for non-sensitive configuration
* Docker secrets for passwords

---

### Docker Network vs Host Network

A custom Docker bridge network isolates the services and allows controlled communication between them.

Host networking is not used, as it removes isolation and violates subject requirements.

---

### Docker Volumes vs Bind Mounts

Docker named volumes are used for persistent storage.

They allow Docker to manage data while ensuring that:

* Database files are stored in `/home/amersha/data/mariadb`
* WordPress files are stored in `/home/amersha/data/wordpress`

Bind mounts are not directly used in services, as the subject requires named volumes.

---

## 6. Security and Compliance

This project respects all mandatory requirements:

* Executed inside a Virtual Machine
* Uses docker-compose
* One container per service
* Custom Dockerfiles
* No latest tags
* No passwords inside Dockerfiles
* Uses a .env file
* Uses Docker secrets
* Uses named volumes
* Volumes stored under /home/amersha/data
* Custom Docker network
* No host networking
* No infinite loop entrypoints
* NGINX is the only exposed entrypoint
* Port 443 only
* TLSv1.2 / TLSv1.3 only

---

## 7. Resources

* Docker official documentation
* Docker Compose documentation
* NGINX documentation
* MariaDB documentation
* WordPress documentation
* wp-cli documentation

AI tools were used to assist with structure validation, documentation drafting, and compliance verification. All generated content was reviewed and tested manually before submission.
