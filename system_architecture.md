# Smart Home Automation Controller Architecture

## High-Level Architecture

```text
+-------------------+
| Motion Sensor     |
+-------------------+
          |
          v

+-------------------+
| Light Sensor      |
+-------------------+
          |
          v

+-------------------+
| Temperature Sensor|
+-------------------+
          |
          v

+-------------------+
| Door Sensor       |
+-------------------+
          |
          v

+-------------------+
| Manual Override   |
+-------------------+
          |
          v

+----------------------------------+
| FPGA Smart Home Controller       |
|                                  |
| - Input Monitoring              |
| - Control Logic                 |
| - FSM                           |
| - Priority Manager              |
| - Energy Saving Logic           |
| - Security Logic                |
+----------------------------------+
          |
          v

+-------------------+
| Light Output      |
+-------------------+

+-------------------+
| Fan Output        |
+-------------------+

+-------------------+
| AC Output         |
+-------------------+

+-------------------+
| Alarm Output      |
+-------------------+

+-------------------+
| Energy Save LED   |
+-------------------+
```

---

## Input Signal Table

| Signal          | Type  | Description           |
| --------------- | ----- | --------------------- |
| clk             | Input | System clock          |
| reset           | Input | System reset          |
| motion_detected | Input | PIR sensor            |
| dark_room       | Input | Light sensor          |
| temp_high       | Input | Temperature threshold |
| door_open       | Input | Door sensor           |
| security_mode   | Input | Security enable       |
| manual_override | Input | Manual priority       |

---

## Output Signal Table

| Signal      | Type   | Description          |
| ----------- | ------ | -------------------- |
| light_on    | Output | Room light           |
| fan_on      | Output | Fan                  |
| ac_on       | Output | AC                   |
| alarm_on    | Output | Alarm                |
| energy_save | Output | Energy-saving status |

---

## Control Logic Table

| Motion | Dark | Temp High | Door Open | Security | Output        |
| ------ | ---- | --------- | --------- | -------- | ------------- |
| 1      | 1    | 0         | 0         | 0        | Light ON      |
| 0      | 0    | 1         | 0         | 0        | Fan ON, AC ON |
| 0      | 0    | 0         | 1         | 1        | Alarm ON      |
| 0      | 0    | 0         | 0         | 0        | Energy Save   |

---

## Priority Table

| Priority | Condition           |
| -------- | ------------------- |
| Highest  | Manual Override     |
| High     | Security Alarm      |
| Medium   | Temperature Control |
| Low      | Lighting Automation |
| Lowest   | Energy Saving       |

---

## FSM States

STATE_IDLE

STATE_LIGHT_CONTROL

STATE_TEMPERATURE_CONTROL

STATE_SECURITY_ALERT

STATE_ENERGY_SAVE

---

## State Transition Rules

IDLE -> LIGHT_CONTROL

Motion Detected AND Dark Room

IDLE -> TEMPERATURE_CONTROL

Temperature High

IDLE -> SECURITY_ALERT

Door Open AND Security Mode

IDLE -> ENERGY_SAVE

No Motion

SECURITY_ALERT -> IDLE

Security Condition Cleared

TEMPERATURE_CONTROL -> IDLE

Temperature Normal

LIGHT_CONTROL -> IDLE

No Motion

ENERGY_SAVE -> IDLE

Motion Detected
