`timescale 1ns/1ps
module cpu8_tb;
reg         clk = 0;
reg         rst_n = 0;
wire [7:0]  imem_addr;
reg  [15:0] imem [0:255];
wire [15:0] imem_data = imem[imem_addr];

wire [7:0]  dmem_addr;
wire [7:0]  dmem_wdata;
wire        dmem_we;
reg  [7:0]  dmem [0:255];
wire [7:0]  dmem_rdata = dmem[dmem_addr];
wire        halted;

cpu8_top dut (
    .clk(clk),
    .rst_n(rst_n),
    .imem_addr(imem_addr),
    .imem_data(imem_data),
    .dmem_addr(dmem_addr),
    .dmem_wdata(dmem_wdata),
    .dmem_rdata(dmem_rdata),
    .dmem_we(dmem_we),
    .halted(halted)
);

always #5 clk = ~clk;

always @(posedge clk) begin
    if (dmem_we) dmem[dmem_addr] <= dmem_wdata;
end

initial begin
    $dumpfile("sim/cpu8.vcd");
    $dumpvars(0, cpu8_tb);

    dmem[8'h01] = 8'd10;

    imem[0] = {4'b0001, 4'b0000, 8'd5};
    imem[1] = {4'b0100, 4'b0000, 8'h01};
    imem[2] = {4'b0011, 4'b0000, 8'h10};
    imem[3] = {4'b1111, 4'b0000, 8'h00};

    #12 rst_n = 1;
    repeat (10) @(posedge clk);

    if (halted && dmem[8'h10] == 8'd15)
        $display("PASS: halted=%b dmem[0x10]=%0d", halted, dmem[8'h10]);
    else
        $display("FAIL: halted=%b dmem[0x10]=%0d", halted, dmem[8'h10]);

    $finish;
end
endmodule
