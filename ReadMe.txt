# PIC16F84A Smart Input Processing and LED Display System

An Embedded Systems project developed using the PIC16F84A microcontroller and Assembly language, with circuit design and simulation using Proteus 8.

## Project Overview

This project implements a smart input processing system that reads a 4-bit unsigned number through four input switches, processes the value, and displays the calculated result using eight LEDs connected to PORTB.

An ENTER button is used to trigger the input processing operation.

## Features

- Reads a 4-bit unsigned input (0–15) through four switches connected to PORTA (RA0–RA3).
- Uses an ENTER button connected to RA4 to trigger input processing.
- Calculates the result using:

  `Result = (Input × 2) + 1`

- Displays the calculated result in binary using eight LEDs connected to PORTB.
- Maintains an 8-bit counter that increments every time a new result is displayed.
- When the counter reaches 10, displays the predefined binary pattern:

  `11011011`

- Keeps the special pattern displayed for approximately 2 seconds.
- Resets the counter after the delay and resumes normal operation.

## Interrupt Management

The Global Interrupt Enable (GIE) bit in the INTCON register is temporarily disabled before entering the delay routine and re-enabled after the delay completes.

This prevents interrupt service routines from executing during the delay interval.

## Hardware Components

- PIC16F84A Microcontroller
- Four SPST input switches
- One SPST ENTER switch
- Eight blue LEDs
- 330Ω LED current-limiting resistors
- 10kΩ pull-down resistors
- 4 MHz crystal oscillator
- 22pF capacitors
- 5V power supply

## Software and Tools

- Assembly Language (MPASM)
- Proteus 8 Professional
- PIC16F84A
- MPASM Assembler and MPLINK

## Pin Configuration

| PIC Pin | Function |
|---|---|
| RA0–RA3 | 4-bit input switches |
| RA4 | ENTER button |
| RB0–RB7 | 8-bit LED output |

## Repository Structure

- `Source_Code/` – Assembly source code.
- `HEX/` – Compiled HEX file.
- `Proteus/` – Proteus project and schematic files.
- `Documentation/` – Circuit screenshots and project documentation.

## How to Run the Project

1. Open the Proteus project from the `Proteus/` directory.
2. Double-click the PIC16F84A component.
3. Set the Program File to the provided HEX file in the `HEX/` directory.
4. Set the processor clock frequency to 4 MHz.
5. Start the simulation.
6. Select a 4-bit input using the four switches.
7. Press ENTER to process and display the result.

## Example

For an input of:

`0001` (Decimal 1)

The calculation is:

`Result = (1 × 2) + 1 = 3`

The expected PORTB output is:

`00000011`

## Author

Rashed

## Project Category

Embedded Systems | Microcontrollers | Assembly Programming | Digital Input/Output

## Documentation 
https://lucid.app/lucidchart/a614cfb8-2d61-4704-aeda-74f0a4024e3d/edit?viewport_loc=-264%2C-1023%2C2007%2C1743%2C0_0&invitationId=inv_32a91ac1-4954-4c29-b8fa-4e404f54919c