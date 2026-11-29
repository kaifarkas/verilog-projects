`timescale 1ns / 1ps
`default_nettype none

// 1-bit 2:1 MUX using behavioral Verilog

module two_one_mux(Y,A,B,S);
    // define input and output ports
    output reg Y;
    input wire A, B, S;
    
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
