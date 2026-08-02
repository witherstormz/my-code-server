FROM codercom/code-server:latest

# Switch to root to install system packages cleanly
USER root

# Install essential CLI tools and clean apt cache in a single layer to minimize size
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
        git \
        curl \
        zsh \
        htop \
        build-essential \
    && rm -rf /var/lib/apt/lists/*

# Switch back to non-root user for security and proper permissions
USER coder
WORKDIR /home/coder

# Pre-install core extensions during build time so you don't wait on startup
RUN code-server --install-extension eamodio.gitlens \
    && code-server --install-extension ms-python.python \
    && code-server --install-extension esbenp.prettier-vscode

# Set default environment variables for speed and behavior
ENV SHELL=/bin/bash
EXPOSE 8080
