`timescale 1ns / 1ps
`default_nettype none

// this module describes the 4-bit carry-lookahead unit written with dataflow Verilog
// second circuit in Figure 1 of the lab manual
// carry depends on G, P, and C0 and not on other carries
module carry_lookahead_unit(C, G, P, C0);
	// ports are wires (dataflow)
	output wire [4:1] C; // for c4, c3, c2, c1
	input wire [3:0] G, P; // G and P are now inputs from the previous circuit
	input wire C0; // input carry

	// carry equations (equations 6-9 from the lab manual)
	assign #4 C[1] = G[0] | (P[0] & C0);
	assign #4 C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C0);
	assign #4 C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C0);
    assign #4 C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & C0);
endmodule