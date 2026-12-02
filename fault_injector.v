`timescale 1ns / 1ps

module fault_injector (
    input  [4:0] cut_response,
    input        fault_en,
    input  [4:0] fault_mask,
    input  [4:0] fault_value,
    output reg [4:0] faulty_response
);

integer i;

always @(*) begin
    faulty_response = cut_response;

    if (fault_en) begin
        for (i = 0; i < 5; i = i + 1) begin
            if (fault_mask[i])
                faulty_response[i] = fault_value[i];
        end
    end
end

endmodule
