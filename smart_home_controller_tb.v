`timescale 1ns/1ps

module smart_home_controller_tb;

    reg clk;
    reg reset;

    reg motion_detected;
    reg dark_room;
    reg temp_high;
    reg door_open;
    reg security_mode;
    reg manual_override;

    wire light_on;
    wire fan_on;
    wire ac_on;
    wire alarm_on;
    wire energy_save;

    //--------------------------------------------------
    // DUT
    //--------------------------------------------------

    smart_home_controller DUT (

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

    //--------------------------------------------------
    // Clock Generation
    //--------------------------------------------------

    always #5 clk = ~clk;

    //--------------------------------------------------
    // Test Sequence
    //--------------------------------------------------

    initial begin

        $dumpfile("waveforms/smart_home.vcd");
        $dumpvars(0, smart_home_controller_tb);

        clk = 0;

        reset = 1;
        motion_detected = 0;
        dark_room = 0;
        temp_high = 0;
        door_open = 0;
        security_mode = 0;
        manual_override = 0;

        #20;
        reset = 0;

        //--------------------------------------------------
        // Test 1
        // Motion + Dark
        //--------------------------------------------------

        #20;
        motion_detected = 1;
        dark_room = 1;

        #40;

        motion_detected = 0;
        dark_room = 0;

        //--------------------------------------------------
        // Test 2
        // Temperature High
        //--------------------------------------------------

        #20;

        temp_high = 1;

        #40;

        temp_high = 0;

        //--------------------------------------------------
        // Test 3
        // Security Alarm
        //--------------------------------------------------

        #20;

        security_mode = 1;
        door_open = 1;

        #40;

        door_open = 0;
        security_mode = 0;

        //--------------------------------------------------
        // Test 4
        // Energy Save
        //--------------------------------------------------

        #40;

        //--------------------------------------------------
        // Test 5
        // Manual Override
        //--------------------------------------------------

        manual_override = 1;

        #40;

        manual_override = 0;

        #50;

        $finish;

    end

endmodule
