# Digital Clock with Multiple Alarms and Stopwatch

A Verilog HDL project implementing a digital clock with multiple alarm functionality and stopwatch features using Verilog HDL and Xilinx Vivado.

## Project Overview

This project focuses on designing and simulating a digital clock system with multiple alarms and stopwatch functionality. It uses a modular RTL architecture, with individual Verilog modules for clock generation, timekeeping, alarm management, countdown timing, calendar functionality, and OLED display control.

## Features

- Digital Clock
- Multiple Alarm Functionality
- Stopwatch
- Countdown Timer
- Calendar Module
- Clock Divider
- OLED Display Controller
- Modular RTL Design
- Individual Verilog Testbenches

## Technologies Used

- Verilog HDL
- Xilinx Vivado
- Git
- GitHub

## Repository Structure

```text
Digital-Clock-Alarm-Stopwatch/
│
├── src/
│   ├── calendar.v
│   ├── clock_alarm_top.v
│   ├── clock_divider.v
│   ├── countdown_timer.v
│   ├── digital_clock.v
│   ├── multi_alarm.v
│   ├── oled_controller.v
│   └── stopwatch.v
│
├── testbench/
│   ├── calendar_tb.v
│   ├── clock_alarm_top_tb.v
│   ├── clock_divider_tb.v
│   ├── countdown_timer_tb.v
│   ├── digital_clock_tb.v
│   ├── multi_alarm_tb.v
│   ├── oled_controller_tb.v
│   └── stopwatch_tb.v
│
├── screenshots/
│   ├── fig-1.jpeg
│   ├── fig-2.jpeg
│   ├── fig-3.jpeg
│   ├── fig-4.jpeg
│   ├── fig-5.jpeg
│   ├── fig-6.jpeg
│   └── fig-7.jpeg
│
└── README.md
```

## RTL Design Modules

| Module | Description |
|---|---|
| calendar.v | Calendar functionality |
| clock_alarm_top.v | Top-level clock and alarm integration |
| clock_divider.v | Clock frequency division |
| countdown_timer.v | Countdown timer functionality |
| digital_clock.v | Digital clock functionality |
| multi_alarm.v | Multiple alarm management |
| oled_controller.v | OLED display control |
| stopwatch.v | Stopwatch functionality |

## Testbench Modules

| Testbench | Description |
|---|---|
| calendar_tb.v | Calendar module testing |
| clock_alarm_top_tb.v | Top-level module testing |
| clock_divider_tb.v | Clock divider testing |
| countdown_timer_tb.v | Countdown timer testing |
| digital_clock_tb.v | Digital clock testing |
| multi_alarm_tb.v | Multiple alarm testing |
| oled_controller_tb.v | OLED controller testing |
| stopwatch_tb.v | Stopwatch testing |

## Software Requirements

- Xilinx Vivado Design Suite
- Windows / Linux operating system
- Git
- GitHub account

## How to Run the Project in Vivado

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add all Verilog files from the `src/` directory.
4. Add the required testbench files from the `testbench/` directory.
5. Select the required testbench as the simulation top module.
6. Click **Run Simulation**.
7. Select **Run Behavioral Simulation**.
8. Observe the simulation waveforms.
9. Verify the outputs against the expected behavior.

## Simulation Screenshots

The `screenshots/` directory contains seven project-related images:

- fig-1.jpeg
- fig-2.jpeg
- fig-3.jpeg
- fig-4.jpeg
- fig-5.jpeg
- fig-6.jpeg
- fig-7.jpeg

These screenshots are provided as visual project references.

## Verification

The repository contains separate testbench files for the RTL modules.

Simulation results should be verified using Xilinx Vivado before claiming successful functional testing.

## Future Enhancements

- Add 12-hour and 24-hour clock formats.
- Improve alarm configuration.
- Add alarm snooze functionality.
- Improve OLED display integration.
- Add FPGA board implementation.
- Include XDC constraint files.
- Add detailed simulation waveforms.

## Project Status

**Source Code and Testbenches Uploaded**

The RTL source files, testbench files, and project screenshots are available in the repository.

Functional verification and FPGA hardware implementation should be documented after successful testing.

## Author

**Puli Geethika**

GitHub Username: geethikapuli03-rgb

## GitHub Repository

[Digital Clock Alarm Stopwatch](https://github.com/geethikapuli03-rgb/Digital-Clock-Alarm-Stopwatch)

## License

This project is developed for academic and educational purposes.
