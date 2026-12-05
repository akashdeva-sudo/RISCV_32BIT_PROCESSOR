module instruction_memory (
    input wire [31:0] address,
    output reg [31:0] instruction
);

always @(*) begin

    case (address[5:2])

        4'd0: instruction = 32'h00A00093;
        4'd1: instruction = 32'h01400113;
        4'd2: instruction = 32'h002081B3;
        4'd3: instruction = 32'h40110233;
        4'd4: instruction = 32'h0020F2B3;
        4'd5: instruction = 32'h0020E333;
        4'd6: instruction = 32'h00302023;
        4'd7: instruction = 32'h00002383;
        4'd8: instruction = 32'h00318463;
        4'd9: instruction = 32'h06300413;
        4'd10: instruction = 32'h00700493;

        default: instruction = 32'h00000013;

    endcase

end

endmodule