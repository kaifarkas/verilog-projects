`timescale 1ns / 1ps
`default_nettype none

// same d latch but written in behavioral Verilog
// when En is high, Q = D
// when En is low, Q keeps previous value

module d_latch_behavioral(
    output reg Q,      // driven in an always block
    output wire notQ,  // driven with a dataflow statement
    input wire D, En   // wires can drive regs
);

    always @(En or D)
        if (En)        // when enable is on, update output with input
            Q = D;     // otherwise hold previous value (else statement not needed)

    assign notQ = ~Q; // regs can be used as inputs out of the always block

endmodule
