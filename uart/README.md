# UART

## Project Summary

This section covers the design of a complete UART transceiver on the Basys3. We start with a transmitter, then extend the design to include a receiver, message selection, and 7-segment display. After building a basic **8N1** (8 data bits / no parity bit / 1 stop bit) UART block, the design is upgraded to send and receive parity bits and implement software flow control. The project is split into several subfolders with each folder building on the last:

| Folder | Description |
|--------|-------------|
| [`tx/`](./tx/) | Sends messages over UART to a PuTTY terminal |
| [`rx/`](./rx/) | Adds RX echo, message selection, and 7-segment display |
| [`parity/`](./parity/) | Adds a parity bit, drops bad data, and adds an error counter |
| [`flowctrl/`](./flowctrl/) | Adds XON/XOFF software flow control |
