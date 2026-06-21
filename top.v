module top(

    input clk,
    input reset,

    input motion_detected,
    input dark_room,
    input temp_high,
    input door_open,
    input security_mode,
    input manual_override,

    output light_on,
    output fan_on,
    output ac_on,
    output alarm_on,
    output energy_save
);

smart_home_controller uut (

    .clk(clk),
    .reset(reset),

    .motion_detected(motion_detected),
    .dark_room(dark_room),
    .temp_high(temp_high),
    .door_open(door_open),
    .security_mode(security_mode),
    .manual_override(manual_override),

    .light_on(light_on),
    .fan_on(fan_on),
    .ac_on(ac_on),
    .alarm_on(alarm_on),
    .energy_save(energy_save)
);

endmodule
