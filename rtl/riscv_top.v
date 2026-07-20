module riscv_top(
    input clk,
    input reset,

    output [31:0] pc,
    output [31:0] instruction,
    output [31:0] alu_result,
    output [31:0] memory_data
);

// Internal wires
wire [31:0] immediate;
wire [31:0] read_data1;
wire [31:0] read_data2;

wire RegWrite;
wire MemRead;
wire MemWrite;
wire MemtoReg;
wire ALUSrc;
wire Branch;

wire [1:0] ALUOp;
wire [2:0] alu_ctrl;

//========================
// Program Counter
//========================
pc PC(
    .clk(clk),
    .reset(reset),
    .pc_out(pc)
);

//========================
// Instruction Memory
//========================
instruction_memory IM(
    .address(pc),
    .instruction(instruction)
);

//========================
// Control Unit
//========================
control_unit CU(
    .opcode(instruction[6:0]),
    .RegWrite(RegWrite),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemtoReg(MemtoReg),
    .ALUSrc(ALUSrc),
    .Branch(Branch),
    .ALUOp(ALUOp)
);

//========================
// Register File
//========================
register_file RF(
    .clk(clk),
    .we(RegWrite),
    .rs1(instruction[19:15]),
    .rs2(instruction[24:20]),
    .rd(instruction[11:7]),
    .write_data(memory_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

//========================
// Immediate Generator
//========================
immediate_generator IG(
    .instruction(instruction),
    .immediate(immediate)
);

//========================
// ALU Control
//========================
alu_control AC(
    .ALUOp(ALUOp),
    .funct3(instruction[14:12]),
    .funct7(instruction[30]),
    .alu_ctrl(alu_ctrl)
);

//========================
// ALU
//========================
alu ALU(
    .a(read_data1),
    .b(ALUSrc ? immediate : read_data2),
    .alu_control(alu_ctrl),
    .result(alu_result)
);

//========================
// Data Memory
//========================
data_memory DM(
    .clk(clk),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .address(alu_result),
    .write_data(read_data2),
    .read_data(memory_data)
);

endmodule
