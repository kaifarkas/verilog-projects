`timescale 1ns / 1ps
`default_nettype none

module mux_4bit_4to1(Y,A,B,C,D,S); // needed extra C and D inputs
    
    
    // define input and output ports
    output reg [3:0] Y; // output is reg so it can be changed in the always block
    input wire [3:0] A,B,C,D; // four 4-bit inputs
    input wire [1:0] S; // select bit should be 2-bit to handle 4 inputs
    
    always @(*) // * triggers the always block if any signal changes
        case(S) // select is based on S
            2'b00: Y = A; // when S = 2-bit binary 00, then set Y = A
            2'b01: Y = B; // when S = 2-bit binary 01, then set Y = B
            2'b10: Y = C; // when S = 2-bit binary 10, then set Y = C
            2'b11: Y = D; // when S = 2-bit binary 11, then set Y = D
        endcase
endmodule
