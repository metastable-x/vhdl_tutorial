# UART RX

**Video:** [VHDL Tutorial — UART: RX](https://youtu.be/bi-zz-XorMY?si=LWbz3-71plvCeMsg)

## Project Summary

Building on our UART transmitter, we now add a receiver. This additon allows us to receive text from a PuTTY terminal and echo it back and send multiple message using a message selector with the 7-segment display shows the currently message. The top level and controller have been updated to handle both TX and RX transactions.

## Files

| File | Description |
|------|-------------|
| `uart_top.vhd` | Top level file for our UART system |
| `uart_rx.vhd` | UART receiver block |
| `uart_ctrl.vhd` | Updated UART controller |
| `ascii_pkg.vhd` | ASCII conversion package |
| `msg_pkg.vhd` | TX message package |
| `uart.xdc` | Basys3 constraint file |

> **Note:**
> Before generating the bitstream, add these shared source files to your Vivado project.
>
> [`../tx/`](../tx/)&ensp;&ensp;&ensp;&ensp;&ensp; -> `uart_tx.vhd`<br>
> [`../../db/`](../../db/)&ensp;&ensp; -> `btn_debounce.vhd`<br>
> [`../../fifo/`](../../fifo/) -> `seg_driver.vhd`

## Change Log

| Date | File | Change | Reason |
|------|------|--------|--------|
| 7/7/26 | `uart_top.vhd`<br>`uart_ctrl.vhd`<br>`msg_pkg.vhd`<br>`uart.xdc` | `btn` → `send` <br> `msg_sel` → `tx_sel` <br> `msg_max` → `ptr_max` | To add more clarity to the design. |
| 12/3/26 | `uart_rx.vhd` | Require a high stop bit before updating `dout`. Use `rx_prev` to detect a falling edge in `idle`. | To reject frames with a low stop bit and prevent a line held low from triggering another frame. |
