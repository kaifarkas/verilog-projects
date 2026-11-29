`timescale 1ns / 1ps
`default_nettype none

// 4-bit 2:1 MUX using behavioral Verilog

module four_bit_mux (Y,A,B,S);
    // define input and output ports
    output reg [3:0] Y; // makes Y 4-bits
    input wire [3:0] A, B; // makes inputs A and B 4-bit
    input wire S; // S must stay 1-bit
    
    // use always block to run when an input changes
    always @(A or B or S)
        begin
            // 1'b0 means 1-bit binary value of 0
            if (S == 1'b0)
                Y = A;
            else
                Y = B;
        end
    
    
endmodule

