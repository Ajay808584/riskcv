`timescale 1ns/1ps

module tb_alu;

reg [31:0] a, b;
reg [2:0] alu_control;
wire [31:0] result;

alu uut (
    .a(a),
    .b(b),
    .alu_control(alu_control),
    .result(result)
);

initial begin
    a = 20;
    b = 10;

    alu_control = 3'b000; #10; // ADD
    alu_control = 3'b001; #10; // SUB
    alu_control = 3'b010; #10; // AND
    alu_control = 3'b011; #10; // OR
    alu_control = 3'b100; #10; // XOR
    alu_control = 3'b101; #10; // SLT

    $finish;
end

initial begin
    $monitor("Time=%0t Control=%b Result=%d", $time, alu_control, result);
end

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);
end

endmodule
