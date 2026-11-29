`timescale 1ns / 1ps
`default_nettype none

// this module describes the summation unit written with dataflow Verilog
// third circuit in Figure 1 of the lab manual
module summation_unit(S, P, C);
	// ports are wires (dataflow)
	output wire [15:0] S; // sum vector
	input wire [15:0] P, C; // propagate and carry vectors

	// sum equation (equation 11 in the lab manual)
	assign #2 S = P ^ C;
endmodule