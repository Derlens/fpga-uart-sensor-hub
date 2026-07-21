# Local validation

Validated in the artifact environment on 2026-07-21:

- PyVerilog parsed all four RTL modules and the self-checking testbench.
- Python UART 8-N-1 reference-model tests passed for all 256 byte values.

An event-driven Verilog simulator was not available locally. The GitHub Actions workflow installs Icarus Verilog and runs the loopback testbench. Review the first CI run before presenting simulation results as completed.
