# Smart Home Automation Controller on FPGA

## Overview

This project implements a Smart Home Automation Controller using Verilog HDL and FPGA design principles.

The controller automatically manages home appliances based on sensor inputs and predefined control rules.

Features include:

* Automatic lighting control
* Fan and AC control
* Security alarm monitoring
* Energy-saving mode
* Finite State Machine (FSM) based decision making
* Simulation and synthesis verification

---

## Problem Statement

Traditional home appliance control requires manual operation, leading to:

* Energy wastage
* Reduced efficiency
* Delayed response
* Limited automation

This project demonstrates how FPGA-based digital logic can automate home control decisions using sensor inputs.

---

## Inputs

| Signal          | Description                 |
| --------------- | --------------------------- |
| clk             | System clock                |
| reset           | System reset                |
| motion_detected | Motion sensor input         |
| dark_room       | Light sensor input          |
| temp_high       | Temperature threshold input |
| door_open       | Door sensor input           |
| security_mode   | Security enable             |
| manual_override | Manual control priority     |

---

## Outputs

| Signal      | Description             |
| ----------- | ----------------------- |
| light_on    | Room light control      |
| fan_on      | Fan control             |
| ac_on       | AC control              |
| alarm_on    | Security alarm          |
| energy_save | Energy-saving indicator |

---

## FSM States

* STATE_IDLE
* STATE_LIGHT_CONTROL
* STATE_TEMPERATURE_CONTROL
* STATE_SECURITY_ALERT
* STATE_ENERGY_SAVE

---

## Control Logic

1. Motion Detected + Dark Room → Light ON
2. High Temperature → Fan ON + AC ON
3. Door Open + Security Mode → Alarm ON
4. Manual Override → Highest Priority
5. No Motion → Energy Saving Mode

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Yosys
* Git
* Linux (Ubuntu)

---

## Folder Structure

```text
rtl/          RTL source files
tb/           Testbenches
waveforms/    VCD waveform files
simulation/   Simulation outputs
reports/      Synthesis reports
docs/         Project documentation
images/       Screenshots
scripts/      Yosys synthesis scripts
constraints/  FPGA constraints
```

---

## Simulation Flow

```bash
iverilog -o simulation/home_controller.out \
rtl/smart_home_controller.v \
tb/smart_home_controller_tb.v

vvp simulation/home_controller.out

gtkwave waveforms/smart_home.vcd
```

---

## Synthesis Flow

```bash
yosys -s scripts/synth.ys
```

---

## Results

* Successful FSM implementation
* Verified functionality using GTKWave
* Synthesized successfully using Yosys
* Resource utilization report generated

---

## Learning Outcomes

* FSM Design
* Verilog RTL Coding
* Testbench Development
* Waveform Analysis
* FPGA-Oriented Design
* Logic Synthesis
* GitHub Project Documentation

---

## Future Improvements

* PWM-based Light Dimming
* Fan Speed Control
* UART Communication
* ESP32 Integration
* MQTT/Home Assistant Interface
* Sensor Debouncing
* FPGA Hardware Deployment
