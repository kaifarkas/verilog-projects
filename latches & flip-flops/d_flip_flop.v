`timescale 1ns / 1ps
`default_nettype none

// using structural Verilog to create a d flip flop using two connected d latches
// Clk used as the input signal instead of En
// Q takes D value on each rising edge of Clk

module d_flip_flop(Q, notQ, Clk, D);

    output wire Q, notQ;
    input wire Clk, D;

    // internal nets
    wire notClk, not_notCLK;
    wire QM; // output of the master latch
    wire notQM; // will be connected to output of master latch Q port (unused)

    // two not gates each with 2ns delay:
    not #2 inv0(notClk, Clk);
    not #2 inv1(not_notCLK, notClk);

    // two d-latches (which don't need delay because they already have delay in them
    // master is enabled when Clk is LOW
    d_latch master (.Q(QM), .notQ(notQM), .En(notClk), .D(D));

    // servant is enabled when Clk is HIGH, not_notCLK could also just be Clk:
    d_latch servant (.Q(Q), .notQ(notQ), .En(not_notCLK), .D(QM)); 
endmodule
