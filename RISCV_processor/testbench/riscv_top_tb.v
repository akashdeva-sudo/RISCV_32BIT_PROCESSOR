`timescale 1ns/1ps

module riscv_top_tb;

    reg clk;
    reg reset;

    // Processor instance
    riscv_top DUT (
        .clk(clk),
        .reset(reset)
    );

    // Clock generation starting cleanly at 0
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        reset = 1'b1;

        // Apply reset
        #20;
        reset = 1'b0;

        // Run processor
        #200;

        $display("RISC-V Processor Simulation Completed");
        $finish;
    end

    // Monitor processor signals
    initial begin
        $monitor(
            "Time=%0t PC=%h Instruction=%h ALU_Result=%h",
            $time,
            DUT.pc,
            DUT.instruction,
            DUT.alu_result
        );
    end

endmodule