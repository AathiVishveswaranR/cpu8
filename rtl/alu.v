`timescale 1ns/1ps
module alu (
input  wire [7:0] a,
input  wire [7:0] b,
input  wire [3:0] op,
output reg  [7:0] y,
output wire       zero,
output reg        carry
);
always @(*) begin
    carry = 1'b0;
    case (op)
        4'b0100: {carry, y} = {1'b0, a} + {1'b0, b}; // ADD
        4'b0101: {carry, y} = {1'b0, a} - {1'b0, b}; // SUB
        4'b0110: y = a & b;                         // AND
        4'b0111: y = a | b;                         // OR
        default: y = b;                             // LDI / LD / pass-through
    endcase
end
assign zero = (y == 8'h00);
endmodule
