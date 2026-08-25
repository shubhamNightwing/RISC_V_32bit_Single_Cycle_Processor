32-bit RISC-V Single-Cycle Processor | Verilog, RTL Design, Simulation

Design and implementation of a 32-bit single-cycle RISC-V processor in System Verilog comprising Program Counter, Instruction Memory, Register File, ALU, Immediate Generator, Data Memory, Instruction Decoder, and Write-Back logic.
RISC-V instructions included in the project are ADD, SUB, AND, OR, XOR, SLT, ADDI, LW, SW, BEQ, JAL, JALR, and LUI, with corresponding control-signal generation.
Instruction decoding and control unit using opcode, funct3, and funct7 fields to generate ALU, memory, register-write, write-back, and PC-selection controls.
Implementation of branch and jump control logic, including conditional BEQ evaluation using ALU zero flag and target-address generation for BEQ, JAL, and JALR.
Developed modular testbenches to verify individual RTL blocks and performed end-to-end functional verification of instruction execution and datapath operation using simulation.
