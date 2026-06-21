# Smart Home Automation Controller on FPGA

## Project Objective

Design and implement a Smart Home Automation Controller using Verilog HDL on FPGA.

The controller will automatically manage:

* Room Lighting
* Fan Control
* AC Control
* Security Alarm
* Energy Saving Mode

based on sensor inputs and manual user controls.

---

## Problem Statement

In conventional homes, users manually control appliances, leading to:

* Energy wastage
* Delayed response
* Reduced safety
* Lack of automation

A Smart Home Controller can automatically manage appliances using sensor information and predefined control logic.

---

## Inputs

| Signal          | Description                  |
| --------------- | ---------------------------- |
| clk             | System clock                 |
| reset           | System reset                 |
| motion_detected | PIR sensor status            |
| dark_room       | Light sensor status          |
| temp_high       | Temperature threshold status |
| door_open       | Door sensor status           |
| security_mode   | Security enabled             |
| manual_override | Manual control enable        |

---

## Outputs

| Signal      | Description              |
| ----------- | ------------------------ |
| light_on    | Room light control       |
| fan_on      | Fan control              |
| ac_on       | AC control               |
| alarm_on    | Security alarm           |
| energy_save | Energy saving indication |

---

## Automation Rules

1. Motion + Dark Room → Turn ON Light
2. High Temperature → Turn ON Fan and AC
3. Door Open + Security Mode → Activate Alarm
4. Manual Override → Highest Priority
5. No Motion → Energy Saving Mode

---

## Design Methodology

1. Requirement Analysis
2. Architecture Design
3. Control Logic Design
4. FSM Development
5. RTL Coding
6. Testbench Development
7. Simulation Verification
8. Synthesis
9. Documentation
10. GitHub Publication

---

## Expected Outcomes

* Fully functional Verilog RTL
* Simulation waveforms
* FPGA synthesis report
* GitHub-ready project
* Placement-ready VLSI project

