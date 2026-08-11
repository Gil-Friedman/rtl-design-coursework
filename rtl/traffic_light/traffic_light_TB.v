`timescale 1ns / 1ps

module traffic_light_TB();

reg clk_TB;
reg reset_TB;
wire Red, Yellow, Green;

Traffic_Light dut (
    .clk(clk_TB),
    .reset(reset_TB),
    .red(Red),
    .yellow(Yellow),
    .green(Green)
);

initial begin
    clk_TB = 1'b0;
    forever #10 clk_TB = ~clk_TB;
end

initial begin
    reset_TB = 1'b1;
    #20 reset_TB = 1'b0;
    #1000 $finish;
end

endmodule
