module riscv_top (
    input wire clk,
    input wire reset,
    output wire [31:0] pc,
    output wire [31:0] instruction
);

wire [31:0] next_pc;
wire [31:0] pc_plus4;
wire [31:0] branch_target;

wire [31:0] reg_data1;
wire [31:0] reg_data2;
wire [31:0] immediate;

wire [31:0] alu_operand_b;
wire [31:0] alu_result;
wire [31:0] memory_data;
wire [31:0] write_back_data;

wire [3:0] alu_control;

wire reg_write;
wire alu_src;
wire mem_write;
wire mem_read;
wire mem_to_reg;
wire branch;
wire zero;


// 1. Program Counter

program_counter PC (
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc)
);


// 2. Instruction Memory

instruction_memory IM (
    .address(pc),
    .instruction(instruction)
);


// 3. Control Unit

control_unit CU (
    .opcode(instruction[6:0]),
    .funct3(instruction[14:12]),
    .funct7(instruction[31:25]),
    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .mem_read(mem_read),
    .mem_to_reg(mem_to_reg),
    .branch(branch),
    .alu_control(alu_control)
);


// 4. Register File

register_file RF (
    .clk(clk),
    .reset(reset),
    .reg_write(reg_write),
    .rs1(instruction[19:15]),
    .rs2(instruction[24:20]),
    .rd(instruction[11:7]),
    .write_data(write_back_data),
    .read_data1(reg_data1),
    .read_data2(reg_data2)
);


// 5. Immediate Generator

immediate_generator IG (
    .instruction(instruction),
    .immediate(immediate)
);


// 6. ALU Input Selection

assign alu_operand_b =
    alu_src ? immediate : reg_data2;


// 7. ALU

alu ALU (
    .operand_a(reg_data1),
    .operand_b(alu_operand_b),
    .alu_control(alu_control),
    .alu_result(alu_result),
    .zero(zero)
);


// 8. Data Memory

data_memory DM (
    .clk(clk),
    .reset(reset),
    .mem_write(mem_write),
    .mem_read(mem_read),
    .address(alu_result),
    .write_data(reg_data2),
    .read_data(memory_data)
);


// 9. Write Back

assign write_back_data =
    mem_to_reg ? memory_data : alu_result;


// 10. Next PC

assign pc_plus4 = pc + 32'd4;

assign branch_target = pc + immediate;

assign next_pc =
    (branch && zero) ? branch_target : pc_plus4;

endmodule