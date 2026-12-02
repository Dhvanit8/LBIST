`timescale 1ns / 1ps

module cut( 
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output reg [4:0] response
    );
reg [3:0] Creg;

integer i;

always @(*) begin
    for(i = 0; i < 4; i = i + 1) begin
        if (i == 0) begin
            {Creg[i], response[i]} = A[i] + B[i] + Cin;
        end
        else begin
            {Creg[i], response[i]} = A[i] + B[i] + Creg[i-1];
        end
    end
response[4] = Creg[3];
end


endmodule
