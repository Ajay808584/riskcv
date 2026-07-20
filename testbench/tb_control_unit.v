`timescale 1ns/1ps

module tb_control_unit;

reg [6:0] opcode;

wire RegWrite;
wire MemRead;
wire MemWrite;
wire MemtoReg;
wire ALUSrc;
wire Branch;
wire [1:0] ALUOp;

control_unit uut (
    .opcode(opcode),
    .RegWrite(RegWrite),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemtoReg(MemtoReg),
    .ALUSrc(ALUSrc),
    .Branch(Branch),
    .ALUOp(ALUOp)
);

initial begin

    // R-Type (ADD)
    opcode = 7'b0110011;
    #10;

    // Load (LW)
    opcode = 7'b0000011;
    #10;

    // Store (SW)
    opcode = 7'b0100011;
    #10;

    // Branch (BEQ)
    opcode = 7'b1100011;
    #10;

    // Immediate (ADDI)
    opcode = 7'b0010011;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t Opcode=%b RegWrite=%b MemRead=%b MemWrite=%b MemtoReg=%b ALUSrc=%b Branch=%b ALUOp=%b",
             $time, opcode, RegWrite, MemRead, MemWrite, MemtoReg, ALUSrc, Branch, ALUOp);
end

initial begin
    $dumpfile("control_unit.vcd");
    $dumpvars(0, tb_control_unit);
end

endmodule
