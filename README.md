# ECE / VLSI Projects

Verilog RTL design projects by **Balaji M**, 4th-year ECE student.

## Projects

| Project | Description |
|---|---|
| [8-bit ALU](alu/alu.v) | Arithmetic Logic Unit with add, subtract, AND, OR, XOR, NOT, shift operations |
| [Synchronous FIFO](fifo/sync_fifo.v) | Parameterised FIFO buffer with full/empty flags |
| [UART Transmitter](uart/uart_tx.v) | Serial UART TX with baud-rate generator |

Each design includes a self-checking testbench where applicable.

## Tools
- Verilog HDL
- Simulation: Icarus Verilog / ModelSim / Vivado

## How to simulate (Icarus Verilog)
```bash
iverilog -o alu_tb alu/alu.v alu/alu_tb.v && vvp alu_tb
iverilog -o fifo_tb fifo/sync_fifo.v fifo/sync_fifo_tb.v && vvp fifo_tb
```
