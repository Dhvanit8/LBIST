`timescale 1ns / 1ps

module bist_controller(
    input clk,
    input rst,
    input en,
    input [4:0] signature_in,
    output reg lfsr_en,
    output reg misr_en,
    output reg done,
    output reg pass,
    output reg seed_load,
    output reg [4:0] signature
    );
parameter [4:0] EXPECTED_SIGNATURE = 5'b11010;
parameter IDLE = 3'b000,
          LOAD_SEED = 3'b001,
          RUN_TEST = 3'b010,
          COUNT_PATTERNS = 3'b011,
          STOP = 3'b100,
          COMPARE = 3'b101,
          DONE = 3'b110;
reg [2:0] current_state;
reg [2:0] next_state;
reg [7:0] pattern_count;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        current_state <= IDLE;
    end else begin
        current_state <= next_state;
    end     
end

always @(*) begin
next_state = IDLE;
    case(current_state)
        IDLE: begin
        if(en)
            next_state = LOAD_SEED;
        else
            next_state = IDLE;
        end
        LOAD_SEED: begin
                next_state = RUN_TEST;
        end
        RUN_TEST: begin
            next_state = COUNT_PATTERNS;
        end
        COUNT_PATTERNS: begin
            if(pattern_count < 255)
                next_state = RUN_TEST;
            else
                next_state = STOP;
        end
        STOP: begin
            next_state = COMPARE;
        end
        COMPARE: begin
            next_state = DONE;
        end
        DONE: begin
            next_state = DONE;
        end
        default: begin
            next_state = IDLE;
        end    
    endcase
end
always @(posedge clk or posedge rst) begin //pass logic 
    if (rst) begin
        pass <= 0;
    end
    else if (current_state == COMPARE) begin
        if (signature == EXPECTED_SIGNATURE)
            pass <= 1;
        else
            pass <= 0;
    end
end
always @(*) begin //assigning all the default values to outputs
lfsr_en = 0;
misr_en = 0;
seed_load = 0;
done = 0;
    case (current_state) 
        IDLE: begin
            lfsr_en = 0;
            misr_en = 0;
            seed_load = 0;
            done = 0;
        end
        LOAD_SEED: begin
            seed_load = 1;
            lfsr_en = 0;
            misr_en = 0;
            done = 0;
        end
        RUN_TEST: begin
            lfsr_en = 1;
            seed_load = 0;
            misr_en = 0;
            done = 0;
        end
        COUNT_PATTERNS: begin
            lfsr_en = 0;
            misr_en = 1;
            seed_load = 0;
            done = 0;
        end
        STOP: begin
            misr_en = 0;
            seed_load = 0;
            done = 0;
            lfsr_en = 0;
        end
        COMPARE: begin
            misr_en = 0;
            seed_load = 0;
            done = 0;
            lfsr_en = 0;
        end
        DONE: begin
            done = 1;
            lfsr_en = 0;
            seed_load = 0;
            misr_en = 0;
        end 
        default: begin
            done = 0;
            lfsr_en = 0;
            seed_load = 0;
            misr_en = 0;
        end
    endcase
end

always @(posedge clk or posedge rst) begin
    if(rst) begin
        pattern_count <= 0;
    end
    else if(current_state == IDLE) begin
        pattern_count <= 0;
    end
    else if (current_state == COUNT_PATTERNS) begin
        pattern_count <= pattern_count + 1;
    end
            
end

always @(posedge clk or posedge rst) begin
    if(rst) begin 
        signature <= 0;
    end
    else begin
        if(current_state == STOP) begin
            signature <= signature_in;
        end    
    end
end
endmodule