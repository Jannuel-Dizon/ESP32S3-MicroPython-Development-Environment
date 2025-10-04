# ESP32S3 MicroPython Development Environment

This project provides a consistent, Docker-based development environment for working with the ESP32S3 and MicroPython.

## Prerequisites

1.  **Docker Desktop:** You must have Docker installed and running on your system.
2.  **Git:** Required for cloning the repository.
3.  **Text Editor with SSH:** A modern text editor like Zed or VS Code (with the Remote - SSH extension) is recommended.

## Quick Start

1.  **Make Scripts Executable (First Time Only):**
    After cloning the repository, you may need to give the shell scripts execute permissions.
    ```bash
    chmod +x build.sh
    chmod +x run.sh
    ```

2.  **Build the Docker Image:**
    From the root of this project, run the build script. This only needs to be done once.
    ```bash
    ./build.sh
    ```

3.  **Find Your ESP32S3 Device Path:**
    Plug in your ESP32S3 board and find its device name. This is different for each operating system. You may need to install a driver for the USB-to-serial chip on your board (e.g., CP210x or CH340).

    * **Linux**: Open a terminal and run `dmesg | grep tty`. Look for a new device like `/dev/ttyUSB0` that appears after you plug in the board.
    * **macOS**: Open a terminal and run `ls /dev/tty.*`. Look for a device that looks like `/dev/tty.SLAB_USBtoUART` or `/dev/tty.usbserial-XXXX`.
    * **Windows (using WSL2)**: Attach the USB device to your WSL environment.
        * Open PowerShell as an Administrator and run `winget install --interactive --exact dorssel.usbipd-win`.
        * Run `usbipd wsl list`. Find the BUSID for the ESP32S3.
        * Run `usbipd wsl attach --busid <BUSID>`.
        * Now, in your WSL terminal, run `dmesg | grep tty` to find the device name, like `/dev/ttyS3`.

4.  **Run the Container:**
    Run the `run.sh` script from the project root, passing the device path as an argument.
    * Linux Example:
        ```bash
        ./run.sh /dev/ttyUSB0
        ```
    * macOS Example:
        ```bash
        ./run.sh /dev/tty.SLAB_USBtoUART
        ```

## Development Workflow

### Connect Your Editor (Remote SSH)
* **Host:** `localhost`
* **User:** `root`
* **Password:** `ESP32S3development` (from the Dockerfile)
* **Port:** `2224`

### Flashing MicroPython Firmware (First Time Setup)

1.  **SSH into the Container:**
    Connect to the running container via SSH through your text editor or the terminal.

2.  **Run the Flashing Script:**
    From inside the container's terminal, run the `flash_firmware` command. It will automatically download a stable version of the firmware and guide you through the process.
    ```bash
    flash_firmware
    ```

### Basic MicroPython Workflow

(This section remains the same as `mpremote` is board-agnostic)

### Managing the Container

* **Stopping the Container:**
    ```bash
    docker stop ESP32_DevContainer
    ```
* **Viewing Logs:**
    ```bash
    docker logs ESP32_DevContainer
    ```
