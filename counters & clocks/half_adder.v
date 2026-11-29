`timescale 1ns / 1ps
`default_nettype none

// half adder written with dataflow Verilog
module half_adder(S, Cout, A, B);

    output wire S;      // sum bit
    output wire Cout;   // carry out
    input  wire A, B;   // one-bit inputs

    assign S = A ^ B;   // sum is 1 when one input is 1 
    assign Cout = A & B;   // carry is 1 only when both inputs are 1 

endmodule
