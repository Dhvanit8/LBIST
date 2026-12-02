`timescale 1ns / 1ps

module misr(
    input clk,
    input rst,
    input en, //starts the MISR but data from cut will only flow when cut_en is 1.
    input cut_en, //enables flow from cut
    input [4:0] misr_in,
    output [4:0] misr_out
);

reg [4:0] misr_reg;
always @(posedge clk) begin
    if(rst)
        misr_reg <= 5'b00000;
    else if (en) begin
        if (cut_en) begin
            misr_reg[4] <= misr_reg[0] ^ misr_reg[2] ^ misr_in[4];
            misr_reg[3] <= misr_reg[4] ^ misr_in[3];
            misr_reg[2] <= misr_reg[3] ^ misr_in[2];
            misr_reg[1] <= misr_reg[2] ^ misr_in[1];
            misr_reg[0] <= misr_reg[1] ^ misr_in[0];
        end
    end
end
assign misr_out = misr_reg;

endmodule
