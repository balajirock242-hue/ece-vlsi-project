# Single-Cycle RISC-V CPU (RV32I subset) in Verilog

By Balaji M, ECE

Supports ADD, SUB, AND, OR, XOR, ADDI, LW, SW, BEQ, JAL.
32 registers, instruction memory, data memory, PC, ALU, control decode.

## Test program
x1=5, x2=7, x3=x1+x2=12, x4=x3-x1=7, store x3, load x5=12. PASS.

## Run
```bash
iverilog -o riscv_cpu_tb riscv_cpu.v riscv_cpu_tb.v
vvp riscv_cpu_tb
```

## Viva points
- Single cycle: fetch, decode, execute, memory, writeback in one clock.
- x0 is always zero.
- Immediate formats I, S, B, J sign-extended.
- Future: pipeline, hazard detection, cache, full RV32I.
