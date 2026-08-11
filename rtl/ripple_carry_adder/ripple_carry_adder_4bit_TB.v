`timescale 1ns / 1ps

// Self-checking exhaustive testbench added for the portfolio version.
module ripple_carry_adder_4bit_TB();
reg [3:0] a, b;
reg cin;
wire [3:0] sum;
wire carry;
reg [4:0] expected;
integer ai, bi, ci;

ripple_carry_adder_4bit dut (
    .a(a), .b(b), .cin(cin), .sum(sum), .carry(carry)
);

initial begin
    for (ai = 0; ai < 16; ai = ai + 1) begin
        for (bi = 0; bi < 16; bi = bi + 1) begin
            for (ci = 0; ci < 2; ci = ci + 1) begin
                a = ai;
                b = bi;
                cin = ci;
                #1;
                expected = a + b + cin;
                if ({carry, sum} !== expected) begin
                    $display("FAIL: a=%b b=%b cin=%b got=%b expected=%b",
                             a, b, cin, {carry, sum}, expected);
                    $finish;
                end
            end
        end
    end

    $display("PASS: all 512 input combinations matched");
    $finish;
end

endmodule
