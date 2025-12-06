# Use Ubuntu 22.04 as the base image
FROM ubuntu:22.04

# Set environment variables to avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Update and install necessary packages
RUN apt-get update && \
    apt-get install -y \
        curl \
        unzip \
        tigervnc-standalone-server \
        qemu-kvm \
        qemu-system-x86 \
        firefox \
        openbox \
        neofetch \
        kitty \
        sudo \
        wget \
        gnupg2 \
        lsb-release \
        software-properties-common && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Install Node.js (required for Code Server)
RUN curl -fsSL https://deb.nodesource.com/setup_14.x | bash - && \
    apt-get install -y nodejs

# Install Code Server
RUN curl -fsSL https://code-server.dev/install.sh | sh

# Expose port for Code Server
EXPOSE 8080

# Set a default user (optional, improves security)
RUN useradd -m coder && echo "coder:coder" | chpasswd && adduser coder sudo
USER coder
WORKDIR /home/coder

# Start Code Server
CMD ["code-server", "--auth", "none", "--host", "0.0.0.0", "--bind-addr", "0.0.0.0:8080"]
