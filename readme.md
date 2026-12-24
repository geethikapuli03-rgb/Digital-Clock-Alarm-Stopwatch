
# Digital Clock with Multiple Alarms and Stopwatch

A digital clock system developed using **Verilog HDL** and **Xilinx Vivado**. The project is designed to implement real-time clock functionality, multiple alarms, and a stopwatch using digital logic.

## 📌 Project Overview

The Digital Clock with Multiple Alarms and Stopwatch is a Verilog-based digital design project. It aims to combine three essential time-management functionalities into a single digital system.

The design is organized into separate RTL modules for better modularity, testing, debugging, and future enhancements.

## ✨ Features

- **Digital Clock:** Displays and maintains time in hours, minutes, and seconds.
- **Multiple Alarms:** Supports configuring multiple alarms to trigger at specified times.
- **Stopwatch:** Provides stopwatch functionality to measure elapsed time.
- **Modular Design:** Uses separate Verilog modules for different functionalities.
- **Simulation Support:** Includes testbenches for functional verification using Xilinx Vivado.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Verilog HDL | Hardware Description Language |
| Xilinx Vivado | RTL design and simulation |
| Git | Version control |
| GitHub | Source code hosting |

## 📂 Repository Structure

```text
Digital-Clock-Multiple-Alarms-Stopwatch/
│
├── rtl/
│   ├── digital_clock.v
│   ├── alarm.v
│   ├── stopwatch.v
│   └── top_module.v
│
├── testbench/
│   ├── digital_clock_tb.v
│   ├── alarm_tb.v
│   ├── stopwatch_tb.v
│   └── top_module_tb.v
│
├── simulation/
│   ├── waveforms/
│   │   └── simulation_waveforms
│   │
│   └── screenshots/
│       └── simulation_screenshots
│
├── constraints/
│   └── design_constraints.xdc
│
├── docs/
│   ├── block_diagram.png
│   └── design_documentation.md
│
└── README.md
```

*Note: The filenames above represent the proposed project organization. Add or rename files according to your actual implementation.*

## ⚙️ Project Modules

### 1. Digital Clock Module

Responsible for maintaining and updating the current time.

**Functionalities:**
- Maintains hours, minutes, and seconds.
- Updates time using a clock signal.
- Handles time rollover.
- Supports reset functionality.

### 2. Multiple Alarm Module

Responsible for configuring and checking multiple alarm times.

**Functionalities:**
- Stores configured alarm times.
- Compares the current time with alarm settings.
- Generates an alarm signal when a match occurs.
- Supports multiple alarm configurations.

### 3. Stopwatch Module

Responsible for measuring elapsed time.

**Functionalities:**
- Start stopwatch.
- Stop or pause stopwatch.
- Reset stopwatch.
- Track elapsed hours, minutes, and seconds.

### 4. Top Module

Integrates the digital clock, multiple alarm, and stopwatch modules into a single system.

**Functionalities:**
- Connects individual modules.
- Coordinates clock and reset signals.
- Integrates alarm and stopwatch outputs.
- Provides the overall system interface.

## 🔬 Simulation and Testing

The project is intended to be simulated using **Xilinx Vivado Simulator**.

### Simulation Steps

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add all Verilog source files from the `rtl/` directory.
4. Add testbench files from the `testbench/` directory.
5. Select the appropriate top-level simulation module.
6. Run behavioral simulation.
7. Observe the output waveforms.
8. Export simulation results and screenshots.

### Test Cases

| Test Case | Description |
|---|---|
| TC01 | Verify digital clock initialization |
| TC02 | Verify seconds increment |
| TC03 | Verify minute rollover |
| TC04 | Verify hour rollover |
| TC05 | Verify alarm time configuration |
| TC06 | Verify alarm triggering |
| TC07 | Verify multiple alarm configurations |
| TC08 | Verify stopwatch start operation |
| TC09 | Verify stopwatch stop operation |
| TC10 | Verify stopwatch reset operation |
| TC11 | Verify top-level module integration |

## 📊 Expected Results

- The digital clock should correctly maintain and update time.
- The alarm module should generate an alert when the configured time matches the current time.
- Multiple alarm configurations should operate independently as designed.
- The stopwatch should correctly measure elapsed time.
- All modules should work together through the top-level design.

*Actual results should be documented after running and verifying the simulations.*

## 🚀 Future Enhancements

- Add 12-hour and 24-hour time formats.
- Add alarm enable and disable functionality.
- Add snooze functionality.
- Integrate a seven-segment display.
- Add physical push-button controls.
- Implement the design on an FPGA development board.

## 📌 Project Status

**Status: In Development**

The repository is organized to accommodate RTL source code, testbenches, simulation waveforms, screenshots, constraints, and documentation.

Complete source files, verified simulation evidence, and hardware implementation details will be added as development progresses.

The project should be considered fully tested only after the relevant testbenches have been executed and their results verified.


## 📄 License

This project is intended for academic and educational purposes.
