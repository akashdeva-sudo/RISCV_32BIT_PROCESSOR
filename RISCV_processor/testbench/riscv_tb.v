`timescale 1ns/1ps

module riscv_tb;

reg clk;
reg reset;

wire [31:0] pc;
wire [31:0] instruction;


// Instantiate RISC-V Processor

riscv_top dut (
    .clk(clk),
    .reset(reset),
    .pc(pc),
    .instruction(instruction)
);


// Clock generation

always #5 clk = ~clk;


// Test sequence

initial begin

    clk = 0;
    reset = 1;

    // Apply reset
    repeat (2) @(negedge clk);

    reset = 0;

    // Execute instructions
    repeat (12) @(negedge clk);

    #1;

    $display("RISC-V PROCESSOR RESULTS");

    $display("x1 = %d", dut.RF.registers[1]);
    $display("x2 = %d", dut.RF.registers[2]);
    $display("x3 = %d", dut.RF.registers[3]);
    $display("x4 = %d", dut.RF.registers[4]);
    $display("x5 = %d", dut.RF.registers[5]);
    $display("x6 = %d", dut.RF.registers[6]);
    $display("x7 = %d", dut.RF.registers[7]);
    $display("x8 = %d", dut.RF.registers[8]);
    $display("x9 = %d", dut.RF.registers[9]);

    $display("Memory[0] = %d",
             dut.DM.memory[0]);

    // Verification

    if (
        dut.RF.registers[1] == 10 &&
        dut.RF.registers[2] == 20 &&
        dut.RF.registers[3] == 30 &&
        dut.RF.registers[4] == 10 &&
        dut.RF.registers[5] == 0 &&
        dut.RF.registers[6] == 30 &&
        dut.RF.registers[7] == 30 &&
        dut.RF.registers[8] == 0 &&
        dut.RF.registers[9] == 7 &&
        dut.DM.memory[0] == 30
    )

        $display("PASS: ALL TESTS SUCCESSFUL");

    else

        $display("FAIL: CHECK DESIGN");

    $finish;

end

endmodule