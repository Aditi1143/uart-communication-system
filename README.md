# UART (Universal Asynchronous Receiver Transmitter)

A Verilog implementation of a UART communication system consisting of:

- Baud Rate Generator
- UART Transmitter
- UART Receiver

## Features

- Configurable baud tick generator
- 8-bit data transmission
- Start bit detection
- Stop bit verification
- LSB-first transmission
- FSM-based transmitter and receiver
- Separate testbenches for each module

## Modules

### Baud Generator
Generates baud ticks used for UART transmission and reception.

### UART Transmitter
- Waits for transmit enable
- Sends start bit
- Sends 8-bit data (LSB first)
- Sends stop bit

### UART Receiver
- Detects start bit
- Samples incoming bits on baud tick
- Stores received byte
- Checks stop bit
- Raises `data_valid` after successful reception

## Simulation

Verified using EDA Playground.

## Author

Aditi Hallikeri
