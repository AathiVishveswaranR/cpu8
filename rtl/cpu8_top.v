`timescale 1ns/1ps
module cpu8_top (
input  wire        clk,
input  wire        rst_n,
output wire [7:0]  imem_addr,
input  wire [15:0] imem_data,
output wire [7:0]  dmem_addr,
output wire [7:0]  dmem_wdata,
input  wire [7:0]  dmem_rdata,
output wire        dmem_we,
output reg         halted
);
reg [7:0] pc;
reg [7:0] acc;
reg       z_flag;

wire [3:0] opcode = imem_data[15:12];
wire [7:0] imm    = imem_data[7:0];

wire       is_ldi = (opcode == 4'b0001);
wire       is_ld  = (opcode == 4'b0010);
wire       is_st  = (opcode == 4'b0011);
wire       is_alu = (opcode == 4'b0100) || (opcode == 4'b0101) ||
                    (opcode == 4'b0110) || (opcode == 4'b0111);
wire       is_jmp = (opcode == 4'b1000);
wire       is_jz  = (opcode == 4'b1001);
wire       is_hlt = (opcode == 4'b1111);

wire [7:0] alu_b = is_ldi ? imm : dmem_rdata;
wire [7:0] alu_y;
wire       alu_zero;
wire       alu_carry;

alu u_alu (
    .a(acc),
    .b(alu_b),
    .op(opcode),
    .y(alu_y),
    .zero(alu_zero),
    .carry(alu_carry)
);

assign imem_addr  = pc;
assign dmem_addr  = imm;
assign dmem_wdata = acc;
assign dmem_we    = is_st & ~halted;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        pc     <= 8'h00;
        acc    <= 8'h00;
        z_flag <= 1'b1;
        halted <= 1'b0;
    end else if (!halted) begin
        if (is_hlt) begin
            halted <= 1'b1;
        end else begin
            if (is_jmp || (is_jz && z_flag))
                pc <= imm;
            else
                pc <= pc + 8'd1;

            if (is_ldi || is_ld || is_alu) begin
                acc    <= alu_y;
                z_flag <= alu_zero;
            end
        end
    end
end
endmodule
