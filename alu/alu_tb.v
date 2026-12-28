`timescale 1ns/1ps
module alu_tb;
    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] result;
    wire zero, carry;
    alu dut (.a(a), .b(b), .op(op), .result(result), .zero(zero), .carry(carry));
    initial begin
        $monitor("a=%0d b=%0d op=%b result=%0d zero=%b carry=%b", a, b, op, result, zero, carry);
        a=8'd25; b=8'd17; op=3'b000; #10; // ADD = 42
        op=3'b001; #10; // SUB = 8
        op=3'b010; #10; // AND
        op=3'b011; #10; // OR
        op=3'b100; #10; // XOR
        a=8'd0; b=8'd0; op=3'b000; #10; // zero flag
        $finish;
    end
endmodule
