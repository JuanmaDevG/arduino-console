.PHONY: main run

FQBN:=--fqbn arduino:avr:uno
DEVICE:=/dev/ttyACM0

main: main/main.ino
	arduino-cli compile $(FQBN) main

run:
	arduino-cli upload -p $(DEVICE) $(FQBN) main
