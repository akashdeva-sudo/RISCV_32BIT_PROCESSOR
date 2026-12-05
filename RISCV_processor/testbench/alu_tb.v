`timescale 1ns/1ps

module alu_tb;

reg [31:0] A, B;
reg [3:0] ALU_Control;

wire [31:0] ALU_Result;
wire Zero;

alu uut(
    .A(A),
    .B(B),
    .ALU_Control(ALU_Control),
    .ALU_Result(ALU_Result),
    .Zero(Zero)
);

initial begin

    A = 10;
    B = 5;

    ALU_Control = 4'b0000;
    #10;

    ALU_Control = 4'b0001;
    #10;

    ALU_Control = 4'b0010;
    #10;

    ALU_Control = 4'b0011;
    #10;

    ALU_Control = 4'b0100;
    #10;

    $finish;
end

endmodule