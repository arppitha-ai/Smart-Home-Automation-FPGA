`timescale 1ns/1ps

module pwm8_tb;

reg clk;
reg reset;
reg tick;

reg [7:0] duty;

wire pwm_out;

pwm8 DUT (
    .clk(clk),
    .reset(reset),
    .tick(tick),
    .duty(duty),
    .pwm_out(pwm_out)
);

always #5 clk = ~clk;

// Generate tick pulse
always begin
    #20 tick = 1;
    #10 tick = 0;
end

initial begin

    $dumpfile("waveforms/pwm8.vcd");
    $dumpvars(0, pwm8_tb);

    clk = 0;
    reset = 1;
    tick = 0;

    duty = 8'd64;      // 25%

    #50;
    reset = 0;

    #3000;

    duty = 8'd128;     // 50%

    #3000;

    duty = 8'd192;     // 75%

    #3000;

    duty = 8'd255;     // 100%

    #3000;

    $finish;

end

endmodule

