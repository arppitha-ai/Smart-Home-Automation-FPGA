module pwm8(
    input clk,
    input reset,

    input tick,

    input [7:0] duty,

    output reg pwm_out
);

reg [7:0] counter;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter <= 8'd0;
        pwm_out <= 1'b0;
    end
    else if(tick)
    begin
        counter <= counter + 1'b1;

        if(counter < duty)
            pwm_out <= 1'b1;
        else
            pwm_out <= 1'b0;
    end
end

endmodule
