`timescale 1ns / 1ps
`default_nettype none

// using structural Verilog to create an sr latch using 4 NAND gates
// when En is high, S ad R control the stored state
// when En is low, previous state is kept

module sr_latch (Q, notQ, En, S, R);
    output wire Q, notQ;
    input wire En, S, R;
    
    // internal nets here
    // nandSEN is the output of NAND(S, En)
    // nandREN is the output of NAND(R, En)
    wire nandSEN, nandREN;
    
    // each NAND gate has delay of 2 ns
    nand #4 nand0(nandSEN, S, En);
    nand #4 nand1(nandREN, R, En);
    nand #4 nand2(Q, nandSEN, notQ);
    nand #4 nand3(notQ, nandREN, Q);
endmodule
