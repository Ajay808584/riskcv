`timescale 1ns/1ps

module tb_riscv_top;

reg clk;
reg reset;

// Instantiate the processor
riscv_top uut (
    .clk(clk),
    .reset(reset)
);

// Generate clock (10 ns period)
always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    // Hold reset for 10 ns
    #10;
    reset = 0;

    // Run simulation for 200 ns
    #200;

    $finish;
end

// Generate waveform
initial begin
    $dumpfile("riscv_top.vcd");
    $dumpvars(0, tb_riscv_top);
end

endmodule
