# 5-Stage Pipelined 32-bit RISC-V Processor Core

## Overview
A custom 32-bit RISC-V processor core designed from scratch in Verilog HDL. This project implements a classic 5-stage pipeline (Fetch, Decode, Execute, Memory, Writeback) capable of executing the base integer instruction set. 

This core was designed with a heavy focus on architectural accuracy and verification, featuring a robust, custom-built Hazard Unit to resolve complex data dependencies and timing issues on the fly.
<img width="1488" height="877" alt="Screenshot (760)" src="https://github.com/user-attachments/assets/256ff13d-7716-4a49-bbbe-412c3cbbe801" />

## Key Features
* **Architecture:** 32-bit RISC-V (RV32I subset).
* **Pipeline:** 5-stage pipeline with dedicated pipeline registers isolating each stage.
* **Hazard Resolution:** * Custom Hazard Unit implemented to resolve Read-After-Write (RAW) data hazards.
  * Implements **Data Forwarding (Bypassing)** from both EX/MEM and MEM/WB stages directly into the ALU multiplexers.
  * Correctly prioritizes EX/MEM hazards over MEM/WB hazards for double data hazards.
* **Memory:** Byte-addressable Data Memory and word-aligned Instruction Memory.
* **Control Unit:** Main decoder and ALU decoder supporting R-Type, I-Type, S-Type, B-Type, and J-Type instruction formats.

## Toolchain
* **Open-Source Simulation:** Icarus Verilog (`iverilog`) & GTKWave
* **Industry Synthesis & Simulation:** Xilinx Vivado
* **Language:** Verilog HDL

## Synthesis & Documentation
The core is fully synthesizable. The RTL elaboration demonstrates the physical hardware mapping of the 5-stage pipeline, including the integration of the Hazard Unit and data forwarding multiplexers. 

*Note: The highly detailed RTL schematic (PDF) and behavioral simulation waveforms can be found in the `/docs` folder of this repository.*

---
**Author:** Shourya Shukla  
*Electronics and Communication Engineering (ECE), Indian Institute of Information Technology (IIIT), Bhopal*
