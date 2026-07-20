`timescale 1ns/1ps

module tb_alu_control;

reg [1:0] ALUOp;
reg [2:0] funct3;
reg funct7;

wire [2:0] alu_ctrl;

alu_control uut(
    .ALUOp(ALUOp),
    .funct3(funct3),
    .funct7(funct7),
    .alu_ctrl(alu_ctrl)
);

initial begin

    // Load/Store
    ALUOp=2'b00;
    funct3=3'b000;
    funct7=0;
    #10;

    // Branch
    ALUOp=2'b01;
    #10;

    // ADD
    ALUOp=2'b10;
    funct7=0;
    funct3=3'b000;
    #10;

    // SUB
    funct7=1;
    funct3=3'b000;
    #10;

    // AND
    funct7=0;
    funct3=3'b111;
    #10;

    // OR
    funct3=3'b110;
    #10;

    // XOR
    funct3=3'b100;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t ALUOp=%b funct3=%b funct7=%b alu_ctrl=%b",
             $time,ALUOp,funct3,funct7,alu_ctrl);
end

initial begin
    $dumpfile("alu_control.vcd");
    $dumpvars(0,tb_alu_control);
end

endmodule
