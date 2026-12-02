`timescale 1ns / 1ps

module lfsr_tb();

reg clk;
reg rst;
reg en;
reg seed_load;
wire [7:0] current_pattern;

lfsr dut( .clk(clk), .rst(rst), .en(en), .seed_load(seed_load), .current_pattern(current_pattern));

always #5 clk = ~clk;
initial begin 
clk = 0;
rst = 1;
seed_load = 0;
en = 0;
#10
rst = 0;
seed_load = 1;
#10
seed_load = 0;
en = 1;

$monitor( "current pattern: %b ", current_pattern);
end

endmodule
