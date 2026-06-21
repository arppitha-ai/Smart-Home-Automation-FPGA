# FSM Design

## States

### STATE_IDLE

Default state after reset.

Outputs:

* light_on = 0
* fan_on = 0
* ac_on = 0
* alarm_on = 0

---

### STATE_LIGHT_CONTROL

Condition:

motion_detected = 1

AND

dark_room = 1

Action:

light_on = 1

---

### STATE_TEMPERATURE_CONTROL

Condition:

temp_high = 1

Action:

fan_on = 1

ac_on = 1

---

### STATE_SECURITY_ALERT

Condition:

door_open = 1

AND

security_mode = 1

Action:

alarm_on = 1

---

### STATE_ENERGY_SAVE

Condition:

motion_detected = 0

Action:

energy_save = 1

---

## State Priority

1. Manual Override
2. Security Alert
3. Temperature Control
4. Light Control
5. Energy Save

---

## Transition Diagram

IDLE -> LIGHT_CONTROL

IDLE -> TEMPERATURE_CONTROL

IDLE -> SECURITY_ALERT

IDLE -> ENERGY_SAVE

SECURITY_ALERT -> IDLE

TEMPERATURE_CONTROL -> IDLE

LIGHT_CONTROL -> IDLE

ENERGY_SAVE -> IDLE
