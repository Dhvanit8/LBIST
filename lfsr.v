`timescale 1ns / 1ps

module lfsr( 
    input clk,
    input rst,
    input en,
    input seed_load,
    output [7:0] current_pattern
    );
reg [7:0] lfsr_reg;

always@(posedge clk) begin
    if(rst)
        lfsr_reg <= 8'b11111111;
    else if (seed_load) 
        lfsr_reg <= 8'b10101100;
    else if (en)
        begin
        lfsr_reg[7] <= lfsr_reg[6] ^ lfsr_reg[5] ^ lfsr_reg[4] ^ lfsr_reg[0];
        lfsr_reg[6] <= lfsr_reg[7];
        lfsr_reg[5] <= lfsr_reg[6];
        lfsr_reg[4] <= lfsr_reg[5];
        lfsr_reg[3] <= lfsr_reg[4];
        lfsr_reg[2] <= lfsr_reg[3];
        lfsr_reg[1] <= lfsr_reg[2];
        lfsr_reg[0] <= lfsr_reg[1];
        end
end

assign current_pattern = lfsr_reg;


endmodule
