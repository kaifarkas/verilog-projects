`timescale 1ns / 1ps
`default_nettype none

// same d flip flop but written in behavioral Verilog
// Q takes D value on each rising edge of Clk

module d_flip_flop_behavioral (
    output reg Q,
    output wire notQ,
    input wire D,
    input wire Clk // clock signal
);
    // posedge means the positive/rising edge of signal
    // only triggers when Clk goes from low to high
    always @(posedge Clk) // triggers only when clock transitions to high (rising edge)
        Q <= D;
    
    assign notQ = ~Q;

endmodule
