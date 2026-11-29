`timescale 1ns / 1ps
`default_nettype none

// demonstrates clock frequency division using a behavioral counter
module clock_divider(ClkOut, ClkIn);

    output wire [3:0] ClkOut; // four bits of slower clock speeds (ClkOut[3] is slowest, highest bit of Count)
    input wire ClkIn;         // incoming fast clock signal

    parameter n=25;         // makes count 6-bits wide for now (need to set s=25 for the 26 bits later)
    
    reg [n:0] Count;          // counter register, bit width of count is based on n

    // always block increments counter on every rising clock edge
    always @(posedge ClkIn)
        Count <= Count + 1;

    // Wire up ClkOut 4-bit wire
    // Assign the four most significant bits of Count to produce slower clock options

    assign ClkOut[3:0] = Count[n:n-3];
endmodule
