`timescale 1ns / 1ps
`default_nettype none

// creates a 2-bit ripple-carry adder from 2 full adders
// least significant bit added first, with its carry carried to next bit

module adder_2bit(
	output wire Carry, // final carry out digit
	output wire [1:0] Sum, // 2-bit Sum output
	input wire [1:0] A, // 2-bit A input
	input wire [1:0] B // 2-bit B input
);
	wire c0; // carry between full adders

	// first full adder calculates least significant bit
	full_adder fa0(.Cout(c0), .S(Sum[0]), .A(A[0]), .B(B[0]), .Cin(1'b0));

	// cout of the first full adder is cin of the second:
	full_adder fa1(.Cout(Carry), .S(Sum[1]), .A(A[1]), .B(B[1]), .Cin(c0));

endmodule
