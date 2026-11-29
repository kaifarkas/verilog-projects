`timescale 1ns / 1ps
`default_nettype none

// full adder from lab 5 but with delays

module full_adder(S, Cout, A, B, Cin);

    input wire A, B, Cin;
    output wire S, Cout;

    // internal nets
    wire andBCin, andACin, andAB;

    // sum logic has 3-input XOR gate
    assign #6 S = A ^ B ^ Cin;

    // the carrying logic has 2-input AND gates
    assign #4 andAB = A & B;
    assign #4 andBCin = B & Cin;
    assign #4 andACin = A & Cin;

    // Cout has a 3-input OR gate
    assign #6 Cout = andAB | andBCin | andACin;

endmodule
