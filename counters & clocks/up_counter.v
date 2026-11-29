`timescale 1ns / 1ps
`default_nettype none

// 3-bit binary up-counter using structural half-adders and sequential flip-flops (based on Figure 1)
// doesn't include last half adder, which will be included in the second module Threebit_counter

module up_counter (Count, Carry2, En, Clk, Rst);
    // make Count reg so it can change in always block
    output reg [2:0] Count;
    output wire Carry2;
    input wire En, Clk, Rst; // En turns counter on, Clk controls signals, Rst resets count over

    wire [2:0] Sum; // holds outputs from three bit counter (which has the full adders)

    // instantiate 3-bit combinational counter block
    Threebit_counter my_counter (Sum, Carry2, Count, En);

    // asynchronous reset and synchronous register latching
    // checks for posedge Clk OR posedge Rst so Rst can happen even if clock isn't rising (asynchronous Rst)
    always @(posedge Clk or posedge Rst)
        if (Rst)
            Count <= 3'b000; // if Rst, clear count
        else
            Count <= Sum; // else store the current Sum
            // this is what flip-flops in Figure 1 do, Sum goes to D, Q goes to Count
endmodule


// new module in same code file
// contains chained half-adders

module Threebit_counter (Sum, Carry2, Count, En);
    input wire En; // connects to first input, allows counting up
    input wire [2:0] Count; // other inputs are Count, if En is off, it's like adding - to Count
    output wire [2:0] Sum;
    output wire Carry2;

    // make Carry0 and Carry1 internal nets, output Carry 2 to up counter
    // attach internal wire Carry[2] from below to the output wire Carry[2]
    wire [2:0] Carry;

    // instantiate half-adders in a ripple-carry chain
    // if En is 0, circuit adds 0, Count is unchanged
    half_adder ha0 (.S(Sum[0]), .Cout(Carry[0]), .A(Count[0]), .B(En));
    half_adder ha1 (.S(Sum[1]), .Cout(Carry[1]), .A(Count[1]), .B(Carry[0]));
    half_adder ha2 (.S(Sum[2]), .Cout(Carry[2]), .A(Count[2]), .B(Carry[1]));

    // wire up carry[2] -> Carry2 here so we can show it as output
    assign Carry2 = Carry[2];

endmodule