`timescale 1ns / 1ps
`default_nettype none

// using structural Verilog to create a d latch using a NOT gate and 4 NAND gates
// when En is high, Q = D
// when En is low, previous value is kept

module d_latch (Q, notQ, En, D);
    output wire Q, notQ;
    input wire En, D;
    
    // internal nets
    // notD has inverted data
    // nandDEN is "set"
    // nandNDEN is "reset"
    wire notD, nandDEN, nandNotDEN;
    
    not #2 inv0(notD, D);
    nand #2 nand0(nandDEN, D, En);
    nand #2 nand1(nandNotDEN, notD, En);
    nand #2 nand2(Q, nandDEN, notQ);
    nand #2 nand3(notQ, nandNotDEN, Q);
endmodule
