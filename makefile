.PHONY: main flash

FQBN:=--fqbn arduino:avr:uno
DEVICE:=/dev/ttyACM0

main: main/main.ino
	arduino-cli compile $(FQBN) main

flash:
	arduino-cli upload -p $(DEVICE) $(FQBN) main
