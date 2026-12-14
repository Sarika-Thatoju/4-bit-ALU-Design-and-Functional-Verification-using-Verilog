`timescale 1ns/1ps

module alu_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] sel,
    output reg  [3:0] result,
    output reg        carry,
    output wire       zero
);
    always @(*) begin
        result = 4'b0000;
        carry  = 1'b0;

        case (sel)
            3'b000: {carry, result} = {1'b0, a} + {1'b0, b}; // ADD
            3'b001: {carry, result} = {1'b0, a} - {1'b0, b}; // SUB
            3'b010: result = a & b;                         // AND
            3'b011: result = a | b;                         // OR
            3'b100: result = a ^ b;                         // XOR
            3'b101: result = ~a;                            // NOT A
            3'b110: {carry, result} = {1'b0, a} + 5'b00001; // INC A
            3'b111: {carry, result} = {1'b0, a} - 5'b00001; // DEC A
            default: begin result = 4'b0000; carry = 1'b0; end
        endcase
    end

    assign zero = (result == 4'b0000);
endmodule
