`timescale 1ns / 1ps

module Traffic_Light(clk, reset, red, yellow, green);

input clk;
input reset;
output reg red;
output reg yellow;
output reg green;

reg [2:0] state, next_state;
reg [2:0] timer;

localparam S0 = 3'b000,
           S1 = 3'b001,
           S2 = 3'b010,
           S3 = 3'b011,
           S4 = 3'b100,
           S5 = 3'b101;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= S0;
        timer <= 3'b000;
    end else begin
        if (state != next_state) begin
            state <= next_state;
            timer <= 3'b000;
        end else begin
            state <= next_state;
            timer <= timer + 3'b001;
        end
    end
end

always @(*) begin
    next_state = state;

    case (state)
        S0: if (timer == 3'b010) next_state = S1;
        S1: next_state = S2;
        S2: if (timer == 3'b100) next_state = S3;
        S3: if (timer == 3'b101) next_state = S4;
        S4: next_state = S5;
        S5: next_state = S0;
        default: next_state = S0;
    endcase
end

always @(*) begin
    red = 1'b0;
    yellow = 1'b0;
    green = 1'b0;

    case (state)
        S0: red = 1'b1;
        S1: begin
            red = 1'b1;
            yellow = 1'b1;
        end
        S2: green = 1'b1;
        S3: green = timer[0];
        S4: yellow = 1'b1;
        S5: begin end
        default: red = 1'b1;
    endcase
end

endmodule
