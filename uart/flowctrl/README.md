# UART Flow Control

**Video:** [Flow Control Explained: XON / XOFF](https://www.youtube.com/watch?v=eo9qh8hdgw0)

## Project Summary

In this lesson, we cover the fundamentals of flow control, exploring both hardware and software-based methods. We discuss RTS/CTS hardware flow control and XON/XOFF software flow control. We then implement XON/XOFF in VHDL and demonstrate its functionality through UART communication between a Basys3 FPGA board and a PC running PuTTY.

## Files

| File | Description |
|------|-------------|
| `uart_top.vhd` | Top level file |
| `uart_ctrl.vhd` | UART controller with updated flow control logic |
| `uart.xdc` | Basys3 constraint file |

> **Note:**
> Before generating the bitstream, add these shared source files to your Vivado project.
>
> [`../parity/`](../parity/)&ensp; -> `uart_pkg.vhd`, `uart_tx.vhd`, `uart_rx.vhd`<br>
> [`../rx/`](../rx/)&ensp;&ensp;&ensp;&ensp;&ensp; -> `ascii_pkg.vhd`, `msg_pkg.vhd`<br>
> [`../../db/`](../../db/)&ensp;&ensp; -> `btn_debounce.vhd`<br>
> [`../../fifo/`](../../fifo/) -> `seg_driver.vhd`, `fifo.vhd`


