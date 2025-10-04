#!/bin/bash

# This script runs the ESP32 development container in the background and connects a serial device.
# It must be run from the root directory of the project.

# Check if a device path was provided as an argument.
if [ -z "$1" ]; then
    echo "Error: No device path provided."
    echo "Please provide the path to your ESP32S3 device as an argument."
    echo "Example (Linux):   ./run.sh /dev/ttyUSB0"
    echo "Example (macOS):   ./run.sh /dev/cu.SLAB_USBtoUART"
    echo "Example (Windows/WSL): ./run.sh /dev/ttyS3"
    exit 1
fi

DEVICE_PATH=$1
CONTAINER_NAME="ESP32S3MicroPython_DevContainer"

echo "Starting container '${CONTAINER_NAME}' in the background..."
echo "Connecting it to device: ${DEVICE_PATH}"

docker run -d --rm \
    --name ${CONTAINER_NAME} \
    --hostname ESP32S3-Dev \
    --privileged \
    -p 2225:22 \
    --device=${DEVICE_PATH} \
    -v "$(pwd)/workspace:/workspace" \
    -w /workspace \
    esp32s3micropython_devcontainer

echo ""
echo "Container is running. You can now connect with your SSH editor on port 2225."
echo "To see container logs, run: docker logs ${CONTAINER_NAME}"
echo "To stop the container, run: docker stop ${CONTAINER_NAME}"
