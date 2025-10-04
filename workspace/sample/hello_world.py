# A simple script to test that your MicroPython environment is working.
# This script prints a message and counts to 5.

import time

print("Hello from the Teensy 4.1!")
print("This script is running inside the container's MicroPython environment.")

# You can run loops and see the output in your terminal.
for i in range(5):
    print(f"Counting... {i + 1}")
    time.sleep(1)

print("Script finished!")
