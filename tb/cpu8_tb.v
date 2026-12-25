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

    integer i;
    initial begin
        $dumpfile("sim/cpu8.vcd");
        $dumpvars(0, cpu8_tb);

        for (i = 0; i < 256; i = i + 1) begin
            imem[i] = {4'b1111, 4'b0000, 8'h00};
            dmem[i] = 8'h00;
        end

        // Test 1: 5 + 10 = 15 -> dmem[0x10]
        dmem[8'h01] = 8'd10;
        imem[0] = {4'b0001, 4'b0000, 8'd5};   // LDI 5
        imem[1] = {4'b0100, 4'b0000, 8'h01};  // ADD dmem[1]
        imem[2] = {4'b0011, 4'b0000, 8'h10};  // ST dmem[0x10]

        // Test 2: 15 - 15 = 0 -> JZ to addr 6 (skip addr 5)
        dmem[8'h02] = 8'd15;
        imem[3] = {4'b0101, 4'b0000, 8'h02};  // SUB dmem[2] -> 0, Z=1
        imem[4] = {4'b1001, 4'b0000, 8'd6};   // JZ 6
        imem[5] = {4'b0001, 4'b0000, 8'd99};  // Skipped LDI 99

        // Test 3: 0xFF + 0x01 = 0x00 -> dmem[0x11], JMP to addr 10
        dmem[8'h03] = 8'h01;
        imem[6]  = {4'b0001, 4'b0000, 8'hFF}; // LDI 0xFF
        imem[7]  = {4'b0100, 4'b0000, 8'h03}; // ADD dmem[3] -> 0x00
        imem[8]  = {4'b0011, 4'b0000, 8'h11}; // ST dmem[0x11]
        imem[9]  = {4'b1000, 4'b0000, 8'd11}; // JMP 11
        imem[10] = {4'b0001, 4'b0000, 8'd77}; // Skipped LDI 77
        imem[11] = {4'b1111, 4'b0000, 8'h00}; // HLT

        #12 rst_n = 1;
        repeat (25) @(posedge clk);

        if (halted && dmem[8'h10] == 8'd15 && dmem[8'h11] == 8'h00)
            $display("PASS: halted=%b dmem[0x10]=%0d dmem[0x11]=0x%02h", halted, dmem[8'h10], dmem[8'h11]);
        else
            $display("FAIL: halted=%b dmem[0x10]=%0d dmem[0x11]=0x%02h", halted, dmem[8'h10], dmem[8'h11]);

        $finish;
    end
endmodule
