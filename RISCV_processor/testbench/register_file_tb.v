`timescale 1ns/1ps

module register_file_tb;

reg clk;
reg reg_write;
reg [4:0] read_reg1;
reg [4:0] read_reg2;
reg [4:0] write_reg;
reg [31:0] write_data;

wire [31:0] read_data1;
wire [31:0] read_data2;

register_file uut (
    .clk(clk),
    .reg_write(reg_write),
    .read_reg1(read_reg1),
    .read_reg2(read_reg2),
    .write_reg(write_reg),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reg_write  = 0;
    read_reg1  = 5'd0;
    read_reg2  = 5'd0;
    write_reg  = 5'd0;
    write_data = 32'd0;
    #10;

    // Write 100 into register 5
    reg_write  = 1;
    write_reg  = 5'd5;
    write_data = 32'd100;
    #10;

    // Write 200 into register 6
    write_reg  = 5'd6;
    write_data = 32'd200;
    #10;

    // Disable write and read registers 5 and 6
    reg_write  = 0;
    read_reg1  = 5'd5;
    read_reg2  = 5'd6;
    #10;

    $finish;
end

endmodule