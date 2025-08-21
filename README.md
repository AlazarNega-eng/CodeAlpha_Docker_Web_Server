# Task 4: Custom NGINX Web Server with Docker

This repository contains the necessary files to build and run a custom NGINX web server inside a Docker container. The server is configured to serve a simple, static HTML page.

This project was created to fulfill Task 4 of the CodeAlpha DevOps Internship, demonstrating a fundamental understanding of Docker, containerization, and image building.

## 📋 Project Overview

The core of this project is the `Dockerfile`, which defines a simple, reproducible environment for our web server. It uses a lightweight base image (`nginx:alpine`), copies custom website content, and exposes the necessary port.

## 🛠️ Technologies Used

*   **Containerization:** Docker
*   **Web Server:** NGINX (via the official `nginx:alpine` image)
*   **Content:** HTML & CSS

## 🚀 How to Run This Project

### Prerequisites

*   You must have **Docker Desktop** installed and running on your local machine.

### Step-by-Step Instructions

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/AlazarNega-eng/CodeAlpha_Docker_Web_Server
    cd CodeAlpha_Docker_Web_Server
    ```
    *(Replace `YOUR_USERNAME` with your GitHub username)*

2.  **Build the Docker image:**
    Navigate to the project's root directory in your terminal and run the following command. This command uses the `Dockerfile` to build an image and tags it as `codealpha-web-server`.
    ```sh
    docker build -t codealpha-web-server .
    ```

3.  **Run the Docker container:**
    Once the image is built, run this command to start a container from it.
    ```sh
    docker run --name my-nginx-container -d -p 8080:80 codealpha-web-server
    ```
    *   `--name my-nginx-container`: Assigns a name to the running container.
    *   `-d`: Runs the container in detached mode (in the background).
    *   `-p 8080:80`: Maps port 8080 on your machine to port 80 inside the container.

4.  **View the website:**
    Open your favorite web browser and navigate to **[http://localhost:8080](http://localhost:8080)**. You should see the custom welcome page.

## ⚙️ Managing the Container

Here are some essential Docker commands to manage the container's lifecycle:

*   **List all running containers:**
    ```sh
    docker ps
    ```
*   **View the server logs:**
    ```sh
    docker logs my-nginx-container
    ```
*   **Stop the container:**
    ```sh
    docker stop my-nginx-container
    ```
*   **Start the container again:**
    ```sh
    docker start my-nginx-container
    ```
*   **Remove the container (must be stopped first):**
    ```sh
    docker rm my-nginx-container
    ```
---
*This project was completed as part of the CodeAlpha DevOps Internship program.*
