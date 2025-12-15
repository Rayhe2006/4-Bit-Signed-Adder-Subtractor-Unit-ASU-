# 4-Bit Signed Adder-Subtractor Unit (ASU)

## Overview
This project implements a 4-bit Arithmetic Logic Unit capable of performing signed addition and subtraction using 2's complement logic. It is designed in VHDL and features hardware-level Overflow and Carry-out detection.

## Features
* **Mode Selection:** Single control bit (`Cin`) to toggle between Addition (`0`) and Subtraction (`1`).
* **Signed Arithmetic:** Handles inputs from -8 to +7 (4-bit 2's complement).
* **Overflow Detection:** Uses XOR logic to detect signed overflow (e.g., adding two positive numbers resulting in a negative).
* **Efficient Design:** Uses `XOR` gates for conditional inversion rather than a separate subtractor circuit.

## Logic Description
The unit utilizes the equation:
$$Result = A + \bar{B} + 1$$
Where $\bar{B} + 1$ represents the 2's complement of B during subtraction.

### Overflow Logic
Overflow is detected by comparing the internal carry-in of the MSB with the carry-out:
`Overflow <= Sum(4) XOR Sum(3) XOR X(3) XOR YxorCin(3);`

## Simulation
*(Optional: Add a screenshot of your waveform here showing the overflow case we discussed)*

## Tools Used
* Language: VHDL (IEEE 1164)
* Simulator: Quartus Prime
