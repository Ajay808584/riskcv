`timescale 1ns/1ps

module tb_data_memory;

reg clk;
reg MemRead;
reg MemWrite;
reg [31:0] address;
reg [31:0] write_data;
wire [31:0] read_data;

data_memory uut(
    .clk(clk),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .address(address),
    .write_data(write_data),
    .read_data(read_data)
);

always #5 clk = ~clk;

initial begin
    clk = 0;

    // Write 100 to memory[0]
    MemWrite = 1;
    MemRead = 0;
    address = 32'd0;
    write_data = 32'd100;
    #10;

    // Read memory[0]
    MemWrite = 0;
    MemRead = 1;
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t Address=%d WriteData=%d ReadData=%d",
              $time, address, write_data, read_data);
end

initial begin
    $dumpfile("data_memory.vcd");
    $dumpvars(0, tb_data_memory);
end

endmodule
