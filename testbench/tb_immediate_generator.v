`timescale 1ns/1ps

module tb_immediate_generator;

reg [31:0] instruction;
wire [31:0] immediate;

immediate_generator uut(
    .instruction(instruction),
    .immediate(immediate)
);

initial begin

    // I-Type (ADDI x1,x0,10)
    instruction = 32'h00A00093;
    #10;

    // Load (LW)
    instruction = 32'h00402103;
    #10;

    // Store (SW)
    instruction = 32'h0020A223;
    #10;

    // Branch (BEQ)
    instruction = 32'h00208463;
    #10;

    $finish;

end

initial begin
    $monitor("Time=%0t Instruction=%h Immediate=%d",
             $time, instruction, immediate);
end

initial begin
    $dumpfile("immediate_generator.vcd");
    $dumpvars(0, tb_immediate_generator);
end

endmodule
