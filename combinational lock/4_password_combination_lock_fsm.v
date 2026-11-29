`timescale 1ns / 1ps
`default_nettype none

// four-password FSM, where the lock output depends only on the current state
// password is 13 with Key1, 7 with Key2, 9 with Key1, and 5 with Key2
module combination_lock_fsm (
	// output state, usually not needed
	output reg [2:0] state, // 5 total states, so 3 bits needed
	output wire [3:0] Lock, // Lock is 4'b0000 when locked and 4'b1111 when unlocked
	input wire Key1, // BTN0
	input wire Key2, // BTN1
	input wire [3:0] Password, // number inputted from switches
	input wire Reset, 
	input wire Clk
);

	// state logic
	parameter S0 = 3'b000, // where the lock is locked, waiting for number + key
		S1 = 3'b001, // first number is correct, but waiting for second number + key
		S2 = 3'b010, // second number correct, but waiting for third number + key
		S3 = 3'b011, // third number correct, but waiting for fourth number + key (added, new from the 3-password FSM)
		S4 = 3'b100; // lock is unlocked

	// intermediate net for next state logic
	reg [2:0] nextState; 


	// next state logic (changes in state/inputs)
	always @(*) begin
		nextState = state;

		case (state)
			S0: begin // accepted when Key1 is pressed
				if (Key1 && (Password == 4'd13))
					nextState = S1;
			end

			S1: begin
				if (Key2) begin
					if (Password == 4'd7)
						nextState = S2;
					else // wrong number returns lock to initial state
						nextState = S0;
				end
			end

			S2: begin
				if (Key1) begin
					if (Password == 4'd9)
						nextState = S3;
					else
						nextState = S0;
				end
			end

			S3: begin // fourth number is entered with Key2 (BTN1)
				if (Key2) begin
					if (Password == 4'd5)
						nextState = S4;
					else
						nextState = S0;
				end
			end

			S4: begin
				// stays unlocked until reset is asserted
				nextState = S4;
			end

		endcase
	end


// state register which updates only on clock rising edge
	always @(posedge Clk) begin
		if (Reset)
			state <= S0;
		else
			state <= nextState;
	end


// output, ternary operator
// if state == S4, make lock = 4'b1111 (unlocked), otherwise make lock 4'b0000
assign Lock = (state == S4) ? 4'b1111 : 4'b0000;


endmodule
