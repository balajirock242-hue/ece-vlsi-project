// 8-bit ALU
// op: 000 ADD, 001 SUB, 010 AND, 011 OR, 100 XOR, 101 NOT A, 110 SHL A, 111 SHR A
module alu (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [2:0] op,
    output reg  [7:0] result,
    output wire       zero,
    output reg        carry
);
    reg [8:0] sum;
    always @(*) begin
        carry = 1'b0;
        sum = 9'b0;
        case (op)
            3'b000: begin sum = a + b; result = sum[7:0]; carry = sum[8]; end
            3'b001: begin sum = a - b; result = sum[7:0]; carry = sum[8]; end
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            3'b101: result = ~a;
            3'b110: begin result = a << 1; carry = a[7]; end
            3'b111: begin result = a >> 1; carry = a[0]; end
            default: result = 8'b0;
        endcase
    end
    assign zero = (result == 8'b0);
endmodule
