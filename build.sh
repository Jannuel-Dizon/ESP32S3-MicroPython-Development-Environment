#!/bin/bash

# This script builds the Docker image for the ESP32 development environment.
# It should be run from the root directory of the project.

echo "Building the ESP32 development container..."

docker build \
    -t esp32s3micropython_devcontainer \
    -f setup/Dockerfile \
    .

echo "Build complete. Image 'esp32_devcontainer' is ready."
