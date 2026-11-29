`timescale 1ns / 1ps
`default_nettype none

module add_sub(
    output wire [3:0] Sum,
    output wire Overflow,       // 1-bit overflow
    input wire [3:0] opA, opB,  // 4-bit operands
    input wire opSel            // opSel = 1 for SUB, opSel = 0 for ADD
    );
    
    // internal nets
    wire [3:0] notB;
    wire c0, c1, c2, c3;
    
    // XOR gates for B complement
    assign notB[0] = opB[0] ^ opSel; 
    assign notB[1] = opB[1] ^ opSel; 
    assign notB[2] = opB[2] ^ opSel; 
    assign notB[3] = opB[3] ^ opSel; 
    
    // wire up full adders from earlier
    full_adder adder0(Sum[0], c0, opA[0], notB[0], opSel); // Cin of this adder is opSel
    full_adder adder1(Sum[1], c1, opA[1], notB[1], c0); // Cout of adder 1 is Cin
    full_adder adder2(Sum[2], c2, opA[2], notB[2], c1);
    full_adder adder3(Sum[3], c3, opA[3], notB[3], c2);
    
    // overflow detection uses the Cout of the last 2 adders:
    assign Overflow = c2 ^ c3;
    
endmodule
