`timescale 1ns / 1ps
`default_nettype none

// this module describes the generate/propagate unit written with dataflow Verilog
// used for 4-bit carry-lookahead addition, based on the first circuit in Figure 1 in the lab manual
module generate_propagate_unit(G, P, X, Y);
	// ports are wires (dataflow)
	output wire [15:0] G, P; // generate and propagate
	input wire [15:0] X, Y;

	// generate (carry is created) (equation 3 in the lab manual)
	assign #2 G = X & Y;

	// propagate (incoming carry is passed on, needs xor) (equation 10 in the lab manual)
	assign #2 P = X ^ Y;
endmodule