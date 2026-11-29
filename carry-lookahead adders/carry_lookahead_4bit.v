`timescale 1ns / 1ps
`default_nettype none

// this module describes the 4-bit carry-lookahead adder written with structural Verilog
// will use the previous modules
module carry_lookahead_4bit(Cout, S, X, Y, Cin);
	// ports are wires (dataflow)
	output wire Cout; // C4 for 4-bit adder (comes from carry_lookahead_unit module)
	output wire [3:0] S; // final 4-bit sum vector
	input wire [3:0] X, Y; // 4-bit addends
	input wire Cin; // input carry

	// internal propagation nets
	wire [3:0] G, P;

	// internal carry bits (C[0] is Cin, C[4] is Cout)
	wire [4:0] C; // C0 through C4 (5 total)

assign C[0] = Cin;
assign Cout = C[4];

// instantiate generate/propagate unit
generate_propagate_unit gp_unit (.G(G), .P(P), .X(X), .Y(Y));

// instantiate carry-lookahead unit
carry_lookahead_unit cla_unit (.C(C[4:1]), .G(G), .P(P), .C0(C[0]));

// instantiate summation unit
summation_unit sum_unit (.S(S), .P(P), .C(C[3:0]));
endmodule