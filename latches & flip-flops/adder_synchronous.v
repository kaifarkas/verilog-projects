`timescale 1ns / 1ps
`default_nettype none

// synchronous 2-bit adder with input and output registers
// A and B are stored on each rising clock edge
// ripple carry adder calculate's their sum
// output registers take adder result on rising clock edge

module adder_synchronous (Carry_reg, Sum_reg, Clk, A, B);
    // output ports are regs since they must hold their state
    output reg Carry_reg;
    output reg [1:0] Sum_reg;

    input wire Clk; // inputs are normal wires
    input wire [1:0] A, B;
    
    // internal nets
    reg [1:0] A_reg, B_reg; // A and B are wires, hold values in these regs
    wire Carry; // the final Carry_reg is a register that holds value of this wire
    wire [1:0] Sum; // same situation for Sum_reg and Sum
    
    // Instantiate 2-bit ripple carry adder
    adder_2bit adder (.Carry(Carry), .Sum(Sum), .A(A_reg), .B(B_reg));
    
    // create registers:
    // input registers, two 2-bit registers
    always @(posedge Clk) 
	begin // use begin block since there's two statements below
            A_reg <= A; // statements happen concurrently
            B_reg <= B;
	end
    
    // output registers
    always @(posedge Clk) 
	begin
            Carry_reg <= Carry;
            Sum_reg <= Sum;
	end

endmodule
