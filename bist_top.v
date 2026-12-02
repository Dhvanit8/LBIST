`timescale 1ns / 1ps

module bist_top(
    input clk_top,
    input rst_top,
    input en_top,
    input fault_en_top,
    input [4:0] fault_mask_top,
    input [4:0] fault_value_top,
    output [7:0] current_pattern_top,
    output [4:0] response_top,
    output [4:0] signature,
    output done_top,
    output pass_top,
    output [4:0] golden_signature
    );
wire en_controller_lfsr;
wire en_controller_misr;                                    
wire seed_load_top;
wire [4:0] signature_misr_controller;    
wire [4:0] faulty_response_top;
assign golden_signature = 5'b11010;       
                                                                                                                                                                                                                                                                                                          
lfsr inst1 (                                    
    .clk(clk_top),                  
    .rst(rst_top),                  
    .en(en_controller_lfsr),            
    .seed_load(seed_load_top),
    .current_pattern(current_pattern_top)
);

cut inst2 (
    .A(current_pattern_top[7:4]),
    .B(current_pattern_top[3:0]),
    .Cin(1'b0),
    .response(response_top)
);

misr inst3 (
    .clk(clk_top),
    .rst(rst_top),
    .en(en_controller_misr),
    .misr_in(faulty_response_top),
    .misr_out(signature_misr_controller),
    .cut_en(1'b1)
    
);

bist_controller inst4 (
    .clk(clk_top),
    .rst(rst_top),
    .en(en_top),
    .lfsr_en(en_controller_lfsr),
    .misr_en(en_controller_misr),
    .seed_load(seed_load_top),
    .signature_in(signature_misr_controller),
    .signature(signature),
    .done(done_top),
    .pass(pass_top)
);

fault_injector inst5 (
    .cut_response(response_top),
    .fault_en(fault_en_top),
    .fault_mask(fault_mask_top),
    .fault_value(fault_value_top),
    .faulty_response(faulty_response_top)
);

endmodule
