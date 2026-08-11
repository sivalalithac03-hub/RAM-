# 4×8 RAM Using Verilog

## Description

This project implements a simple 4×8 RAM using Verilog HDL. It provides four memory locations, with each location capable of storing 8 bits of data.

## Objective

The objective is to design and simulate a basic RAM module using Verilog HDL and verify its read and write operations using a testbench.

## RAM Specifications

* **Memory Size:** 4 locations
* **Data Width:** 8 bits
* **Address Width:** 2 bits
* **Total Capacity:** 32 bits

## Inputs

* `clk` – Clock signal
* `we` – Write enable
* `addr[1:0]` – Memory address
* `data_in[7:0]` – Data to be written

## Output

* `data_out[7:0]` – Data read from memory

## Working

### Write Operation

When `we = 1`, the input data is stored at the selected address on the positive edge of the clock.

### Read Operation

When `we = 0`, the data stored at the selected address is available at the output.

Example:

```text id="a7q5kx"
Address 00 → Store 10
Address 01 → Store 20
Address 10 → Store 30
Address 11 → Store 40
```

The stored data can then be read using the corresponding address.

## Project Files

* `README.md` – Project documentation
* `ram.v` – Verilog RAM design
* `ram_tb.v` – Testbench
* `simulation_output.txt` – Simulation results

## Tools Used

* Verilog HDL
* Xilinx Vivado / ModelSim / Icarus Verilog
* GitHub

## Applications

* Data storage
* Processor memory
* Embedded systems
* FPGA systems
* Digital electronics
