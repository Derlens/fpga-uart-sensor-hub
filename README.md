# FPGA UART Sensor Hub

A synthesizable Verilog-2001 UART peripheral intended for FPGA or ASIC integration. It combines transmit and receive state machines, synchronous FIFOs, a small memory-mapped register interface, and a self-checking loopback testbench.

## Features

- Parameterized clocks-per-bit setting
- 8-N-1 UART transmitter and receiver
- Four-entry synchronous TX and RX FIFOs
- Memory-mapped data and status registers
- Overflow-safe FIFO logic
- Self-checking loopback testbench with VCD waveform output
- Python frame reference model and source syntax checks

```mermaid
flowchart LR
  BUS[Register bus] --> TXF[TX FIFO]
  TXF --> TX[UART TX]
  RX[UART RX] --> RXF[RX FIFO]
  RXF --> BUS
  TX --> PIN[Serial TX]
  PIN -. loopback .-> RX
```

## Register map

| Address | Access | Description |
|---|---|---|
| `0x0` | R/W | RX data pop / TX data push |
| `0x1` | R | Status: TX empty/full, RX empty/full, TX busy |
| `0x2` | R | FIFO occupancy counts |

## Simulation

```bash
make sim       # requires iverilog and vvp
make syntax    # Python/pyverilog syntax check
pytest -q      # reference-model tests
```

## Resume-ready description

> Designed a synthesizable Verilog UART peripheral with parameterized baud timing, TX/RX state machines, synchronous FIFOs, status registers, and a self-checking loopback testbench; documented the register map and integration constraints for FPGA/ASIC use.
