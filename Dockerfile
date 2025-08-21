# Step 1: Specify the base image
# We use nginx:alpine because it's a very small and secure official NGINX image.
FROM nginx:alpine

# Step 2: Set a working directory (optional but good practice)
WORKDIR /usr/share/nginx/html

# Step 3: Copy the website files
# This command copies the contents of our local 'src' directory
# into the current working directory inside the container.
COPY src/ .

# Step 4: Expose the port the container will listen on
# NGINX listens on port 80 by default.
EXPOSE 80

# Step 5: Command to run when the container starts
# The base NGINX image already has a default command to start the server,
# so we don't need to specify a CMD here. It will run automatically.
