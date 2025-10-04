#!/bin/bash

# This script simplifies the process of flashing MicroPython firmware onto an ESP32.
# It can automatically download a known stable firmware or use a local file if provided.

# --- Configuration ---
# A known, stable version of MicroPython firmware for generic ESP32 boards.
# To update, find a new .bin file URL from: https://micropython.org/download/esp32/
FIRMWARE_URL="https://micropython.org/resources/firmware/ESP32_GENERIC_S3-20250911-v1.26.1.bin"
DOWNLOADED_FIRMWARE_NAME="micropython-firmware.bin"

# --- Style Definitions ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# --- Cleanup Function ---
FIRMWARE_DOWNLOADED=false
cleanup() {
    if [ "$FIRMWARE_DOWNLOADED" = true ] && [ -f "$DOWNLOADED_FIRMWARE_NAME" ]; then
        echo -e "${CYAN}Cleaning up downloaded firmware file...${NC}"
        rm "$DOWNLOADED_FIRMWARE_NAME"
    fi
}
trap cleanup EXIT

# --- Main Logic ---

FIRMWARE_FILE=$1

if [ -z "$FIRMWARE_FILE" ]; then
    echo -e "${CYAN}No local firmware file specified. Downloading default version...${NC}"
    wget -q --show-progress --progress=bar:force:noscroll "$FIRMWARE_URL" -O "$DOWNLOADED_FIRMWARE_NAME"

    if [ $? -ne 0 ]; then
        echo -e "${YELLOW}Error: Failed to download firmware from ${FIRMWARE_URL}.${NC}"
        exit 1
    fi

    echo -e "${GREEN}Download complete.${NC}"
    FIRMWARE_FILE=$DOWNLOADED_FIRMWARE_NAME
    FIRMWARE_DOWNLOADED=true
else
    echo -e "${CYAN}Using local firmware file provided.${NC}"
fi

if [ ! -f "$FIRMWARE_FILE" ]; then
    echo -e "${YELLOW}Error: File not found at '${FIRMWARE_FILE}'.${NC}"
    exit 1
fi

echo ""
echo -e "Using firmware file: ${GREEN}${FIRMWARE_FILE}${NC}"
echo -e "Please connect your ESP32S3 now if you haven't already."
echo ""
echo -e "How: Hold down the 'BOOT' or 'FLASH' button, press and release the 'RESET' or 'EN' button, then release the 'BOOT' button."
echo -e "Waiting for you to prepare the board..."
read -p "Press [Enter] to continue..."

echo ""
echo -e "${CYAN}Attempting to erase flash...${NC}"
esptool.py erase_flash

if [ $? -ne 0 ]; then
    echo -e "${YELLOW}Error: Failed to erase flash. Please check your device connection and bootloader mode.${NC}"
    exit 1
fi

echo -e "${GREEN}Flash erased successfully.${NC}"
echo ""
echo -e "${CYAN}Flashing MicroPython firmware...${NC}"
esptool.py --baud 460800 write_flash 0 "$FIRMWARE_FILE"

if [ $? -ne 0 ]; then
    echo -e "${YELLOW}Error: Failed to flash firmware.${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}Firmware flashing process complete!${NC}"
echo -e "You may need to press the RESET button on your board to start the new firmware."
