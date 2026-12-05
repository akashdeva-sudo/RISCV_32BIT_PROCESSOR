`timescale 1ns/1ps

module data_memory_tb;

reg clk;
reg mem_write, mem_read;
reg [31:0] address, write_data;

wire [31:0] read_data;

data_memory uut(
    .clk(clk),
    .mem_write(mem_write),
    .mem_read(mem_read),
    .address(address),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin

    clk = 0;

    mem_write = 1;
    mem_read = 0;
    address = 0;
    write_data = 100;

    #10;

    mem_write = 0;
    mem_read = 1;
    address = 0;

    #10;

    address = 4;
    #10;

    $finish;
end

endmodule