# Dockerfile for a universal ESP32-S3 + MicroPython development environment.
# Provides a consistent Linux-based environment with all necessary tools pre-installed.
# --- Build Arguments ---
ARG DEBIAN_VERSION=stable-20241016-slim
ARG PASSWORD="ESP32S3development"
ARG ESP32_MODEL=esp32s3

#-------------------------------------------------------------------------------
# 1. Base Image & System Dependencies
#-------------------------------------------------------------------------------

# Use a slim version of Debian for the base operating system.
FROM debian:${DEBIAN_VERSION}

# Redeclare arguments for use in this build stage.
ARG PASSWORD
ARG ESP32_MODEL

# Set the default shell to bash for RUN commands.
SHELL ["/bin/bash", "-c"]

# Set non-interactive mode for package installations to prevent prompts.
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies
RUN apt-get -y update && \
    apt-get install --no-install-recommends -y \
    dos2unix \
    libssl-dev \
    libffi-dev \
    libusb-dev \
    ca-certificates \
    file \
    locales \
    git \
    build-essential \
    wget \
    curl \
    python3 \
    python3-pip \
    python3-venv \
    xz-utils \
    vim \
    nano \
    mc \
    openssh-server \
    clangd

# Install Python packages essential for MicroPython development, including esptool for flashing.
RUN pip3 install --no-cache-dir mpremote pyserial esptool --break-system-packages

# Set the root user's password for SSH access.
RUN echo "root:${PASSWORD}" | chpasswd

# Clean up apt cache to reduce final image size.
RUN apt-get clean -y && \
    apt-get autoremove --purge -y && \
    rm -rf /var/lib/apt/lists/*

#-------------------------------------------------------------------------------
# 2. SSH and Workspace Configuration
#-------------------------------------------------------------------------------

# Create the main workspace directory.
RUN mkdir -p /workspace/

# Configure and enable the SSH server for remote access.
RUN mkdir -p /var/run/sshd && \
    chmod 0755 /var/run/sshd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Expose the standard SSH port.
EXPOSE 22

#-------------------------------------------------------------------------------
# 3. Environment Customization & Entrypoint
#-------------------------------------------------------------------------------

# Set up optional locale settings.
RUN sed -i '/^#.*en_PH.UTF-8/s/^#//' /etc/locale.gen && \
    locale-gen en_PH.UTF-8 && \
    update-locale LANG=en_PH.UTF-8 LC_ALL=en_PH.UTF-8

# Set a default theme for the Midnight Commander file manager.
ENV MC_SKIN=dark

# Copy and set up the entrypoint and flashing scripts.
COPY /setup/scripts/entrypoint.sh /entrypoint.sh
COPY /setup/scripts/flash_firmware.sh /usr/local/bin/flash_firmware
RUN chmod +x /entrypoint.sh && \
    chmod +x /usr/local/bin/flash_firmware && \
    dos2unix /entrypoint.sh && \
    dos2unix /usr/local/bin/flash_firmware
ENTRYPOINT ["/entrypoint.sh"]
