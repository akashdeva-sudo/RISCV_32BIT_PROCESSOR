`timescale 1ns/1ps

module instruction_memory_tb;

    reg [31:0] address;
    wire [31:0] instruction;

    instruction_memory DUT (
        .address(address),
        .instruction(instruction)
    );

    initial begin

        address = 0;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 4;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 8;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 12;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 16;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 20;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 24;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 28;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 32;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 36;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        address = 40;
        #10;
        $display("Address=%h Instruction=%h", address, instruction);

        $finish;

    end

endmodule