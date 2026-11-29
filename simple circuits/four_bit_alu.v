`timescale 1ns / 1ps
`default_nettype none


module four_bit_alu(
    output wire [3:0] Result, // 4-bit output
    output wire Overflow, // 1-bit ovefflow
    input wire [3:0] opA, opB, // 4-bit operands
    input wire [1:0] ctrl // two select bit, c0 and c1, = ctrl[0] and ctrl[1]
    );
    
    // internal nets
    wire [3:0] add_sub_result;
    wire [3:0] and_result;
    wire add_sub_overflow; 
    
    // instantiate 4-bit add_sub
    add_sub addsub0(
        .Sum(add_sub_result),
        .Overflow(add_sub_overflow),
        .opA(opA),
        .opB(opB),
        .opSel(ctrl[1])
    );
    
    // overflow only when computing add or sub
    assign Overflow = add_sub_overflow & ctrl[0];
    
    // AND on opA here
    assign and_result = opA & opB;
    
    // instantiate four_bit_mux here
    four_bit_mux resultmux(Result, and_result, add_sub_result, ctrl[0]);
    
endmodule
