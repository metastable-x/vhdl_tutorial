# UART Parity

**Video:** [VHDL Tutorial — UART: Parity](https://www.youtube.com/watch?v=bard4Q6xuWU)

## Project Summary

Building on our UART RX, we add a parity bit to the frame. Now, `uart_top.vhd`, `uart_tx.vhd`, and `uart_rx.vhd` all operate with a `PARITY` string generic. LEDs are used to count the number of parity errors received over RX. 

## Files

| File | Description |
|------|-------------|
| `uart_top.vhd` | Top level file with parity functionality |
| `uart_tx.vhd` | UART transmitter with parity bit generation  |
| `uart_rx.vhd` | UART receiver with parity checking |
| `uart_pkg.vhd` | Package for UART constants and functions |
| `uart.xdc` | Basys3 constraint file |

> **Note:**
> Before generating the bitstream, add these shared source files to your Vivado project.
>
> [`../rx/`](../rx/)&ensp;&ensp;&ensp;&ensp;&ensp; -> `ascii_pkg.vhd`, `msg_pkg.vhd`, `uart_ctrl.vhd`<br>
> [`../../db/`](../../db/)&ensp;&ensp; -> `btn_debounce.vhd`<br>
> [`../../fifo/`](../../fifo/) -> `seg_driver.vhd`

## Change Log

| Date | File | Change | Reason |
|------|------|--------|--------|
| 11/14/26 | `uart_pkg.vhd` | Changed the `parity_calc` input `msg` to `data` | Using the term `data` is more accurate. |
| 12/3/26 | `uart_rx.vhd` | Require valid parity and a high stop bit before updating `dout` using `rx_prev` to detect a falling edge in `idle` | To reject frames with a low stop bit, count framing errors on the LEDs, and prevent a line held low from triggering another frame. |
| 12/22/26 | `uart_rx.vhd` | Added `rx_meta` and `rx_sync` | Prevent metastablity issues for the previous fixes with `rx_prev`. |

