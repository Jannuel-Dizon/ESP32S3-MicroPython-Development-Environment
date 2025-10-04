# A script to blink the onboard LED of the ESP32.
# This is a great hardware sanity check to confirm you can control the board's pins.

from machine import Pin
import time

# The onboard LED on many generic ESP32 boards is connected to pin 2.
# We configure this pin as an output.
led = Pin(2, Pin.OUT)

print("Starting the blinky script! The onboard LED should be blinking.")

# This infinite loop will run forever.
# To stop it from the REPL, you need to press Ctrl+C.
while True:
    led.on()
    time.sleep(0.5)
    led.off()
    time.sleep(0.5)
