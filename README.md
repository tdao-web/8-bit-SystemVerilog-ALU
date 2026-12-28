# 8-bit-SystemVerilog-ALU

## Project Overview

An 8-bit Arithmetic Logic Unit (ALU) implemented in SystemVerilog with an independent reference model and exhaustive functional verification of 524,288 unique states/combination.

This project was developed to gain hands-on to gain hands-on experience in RTL design, digital logic, and automated functional verification.

## Features
- Two 8-bit input operands
- 3-bit operation selector
- 8-bit output
- Eight arithmetic and logical operations
- Four status flags: Zero, Negative, Carry, and Overflow
- Self-checking SystemVerilog testbench
- Independent arithmetic reference model
- Exhaustive verification of 524,288 input combinations

## Status Flags

- **Z (Zero):** Set when the output (Y) is zero (0000000).
- **N (Negative):** Set when the most significant bit of Y is 1.
- **C (Carry):** Reflects unsigned addition carry,
  subtraction borrow, or a excluded bit during left/right shifting.
- **V (Overflow):** Reflects signed arithmetic overflow
  outside the 8-bit 2's complement range of -128 to 127.

## Verification Methodology

A self-checking testbench was developed using a reusable
SystemVerilog task and an independence reference model that uses/calculates
expected outputs separate from the RTL design.

The verification process includes:

- Testing of 8-bit unsigned/singed boundaries
- Signed overflow and unsigned carry detection
- Independent integer-based arithmetic calculations
- Inequality conditions to detect unknown outputs
- Nested loops to include every combination that exists
- Automated pass/fail counters using if/else statements

Total combinations:

2^8 × 2^8 × 2^3 = 524,288

## Skills Developed

-Combinational RTL design
-Self-checking testbench development
-Independent reference model implementation
-Digital waveform development and debugging
-Basic scripting in SystemVerilog
