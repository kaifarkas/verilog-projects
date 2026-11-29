`timescale 1ns / 1ps
`default_nettype none

module full_adder(S, Cout, A, B, Cin);

    // inputs and outputs here
    input wire A, B, Cin;
    output wire S, Cout; // put missing output wires here
    
    // internal nets here
    wire andBCin, andACin, andAB;
    
    // use dataflow Verilog
    assign S = A ^ B ^ Cin;
    assign andAB = A & B;
    assign andBCin = B & Cin;
    assign andACin = A & Cin;
    
    assign Cout = andAB | andBCin | andACin; // was missing andACin

endmodule
