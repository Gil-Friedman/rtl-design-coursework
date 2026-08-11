`timescale 1ns / 1ps

// Portfolio reconstruction based on the hierarchy and results documented
// in the original academic report. The archived 4-bit source was incomplete.
module ripple_carry_adder_4bit(a, b, cin, sum, carry);
input [3:0] a, b;
input cin;
output [3:0] sum;
output carry;
wire c1, c2, c3;

Full_Adder FA0(a[0], b[0], cin, sum[0], c1);
Full_Adder FA1(a[1], b[1], c1,  sum[1], c2);
Full_Adder FA2(a[2], b[2], c2,  sum[2], c3);
Full_Adder FA3(a[3], b[3], c3,  sum[3], carry);

endmodule
