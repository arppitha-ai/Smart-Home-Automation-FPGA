module smart_home_controller (

    input wire clk,
    input wire reset,

    input wire motion_detected,
    input wire dark_room,
    input wire temp_high,
    input wire door_open,
    input wire security_mode,
    input wire manual_override,

    output reg light_on,
    output reg fan_on,
    output reg ac_on,
    output reg alarm_on,
    output reg energy_save

);

    // FSM State Encoding

    parameter STATE_IDLE                = 3'b000;
    parameter STATE_LIGHT_CONTROL       = 3'b001;
    parameter STATE_TEMPERATURE_CONTROL = 3'b010;
    parameter STATE_SECURITY_ALERT      = 3'b011;
    parameter STATE_ENERGY_SAVE         = 3'b100;

    reg [2:0] current_state;
    reg [2:0] next_state;

    //--------------------------------------------------
    // State Register
    //--------------------------------------------------

    always @(posedge clk or posedge reset)
    begin
        if (reset)
            current_state <= STATE_IDLE;
        else
            current_state <= next_state;
    end

    //--------------------------------------------------
    // Next State Logic
    //--------------------------------------------------

    always @(*)
    begin

        next_state = current_state;

        if (manual_override)
            next_state = STATE_IDLE;

        else if (door_open && security_mode)
            next_state = STATE_SECURITY_ALERT;

        else if (temp_high)
            next_state = STATE_TEMPERATURE_CONTROL;

        else if (motion_detected && dark_room)
            next_state = STATE_LIGHT_CONTROL;

        else
            next_state = STATE_ENERGY_SAVE;

    end

    //--------------------------------------------------
    // Output Logic
    //--------------------------------------------------

    always @(*)
    begin

        light_on    = 0;
        fan_on      = 0;
        ac_on       = 0;
        alarm_on    = 0;
        energy_save = 0;

        case(current_state)

            STATE_IDLE:
            begin
            end

            STATE_LIGHT_CONTROL:
            begin
                light_on = 1;
            end

            STATE_TEMPERATURE_CONTROL:
            begin
                fan_on = 1;
                ac_on  = 1;
            end

            STATE_SECURITY_ALERT:
            begin
                alarm_on = 1;
            end

            STATE_ENERGY_SAVE:
            begin
                energy_save = 1;
            end

            default:
            begin
            end

        endcase

    end

endmodule
