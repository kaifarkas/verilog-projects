`timescale 1ns / 1ps
`default_nettype none

// traffic light controller FSM part 2 (with farm road sensor)
// highwaySignal and farmSignal depends on the state
// RstCount depends on current state and Count input (and farmSensor in S6/S7)
// 11 is green, 10 is yellow, 01 is red
// Since the clock is 50 MHZ, each second is 50,000,000 cycles
module tlc_fsm(
	output reg [2:0] state, // current state, used for debugging
	output reg RstCount, // restarts external counter (always block)
	output reg [1:0] highwaySignal, farmSignal,
	input wire [30:0] Count, // n = 30 means 31-bit counter (from pre-lab)
	input wire farmSensor, // high when a car is waiting on the farm road
	input wire Clk, Rst // clock and reset
);

	// traffic light colors
	parameter [1:0] green = 2'b11, yellow = 2'b10, red = 2'b01;

	// state signal parameters
	parameter [2:0] S0 = 3'd0, // when highway is red, farm is red (1 s)
        S1 = 3'd1, // when highway is green, farm is red (30 s minimum)
        S2 = 3'd2, // when highway is yellow, farm is red (3 s)
        S3 = 3'd3, // when highway is red, farm is red (1 s)
        S4 = 3'd4, // when highway is red, farm is green (3 s minimum)
        S5 = 3'd5, // when highway is red, farm is yellow (3 s)
        S6 = 3'd6, // highway stays green until farmSensor is high
        S7 = 3'd7; // farm stays green while farmSensor is high, up to 15 s more

	reg [2:0] nextState;

	// next state and RstCount (for 50000000 cycles per second)
	// cycles need a -1 because the counter starts counting at 0
	always @(*) begin
		nextState = state;
		RstCount = 1'b0; // start on red, s0
		case (state)
			S0: if (Count == (50000000 - 1)) begin
				nextState = S1;
				RstCount = 1'b1;
			end
			S1: if (Count == (30*50000000 - 1)) begin // 30 s minimum done, wait for a car
				nextState = S6;
				RstCount = 1'b1;
			end
			S2: if (Count == (3*50000000 - 1)) begin
				nextState = S3;
				RstCount = 1'b1;
			end
			S3: if (Count == (50000000 - 1)) begin
				nextState = S4;
				RstCount = 1'b1;
			end
			S4: if (Count == (3*50000000 - 1)) begin // 3 s minimum done, go to extension
				nextState = S7;
				RstCount = 1'b1;
			end
			S5: if (Count == (3*50000000 - 1)) begin
				nextState = S0;
				RstCount = 1'b1;
			end
			S6: if (farmSensor) begin // car waiting on farm road, make highway yellow
				nextState = S2;
				RstCount = 1'b1;
			end
			S7: if (!farmSensor || Count == (15*50000000 - 1)) begin // car left or 15 s used up
				nextState = S5;
				RstCount = 1'b1;
			end
		endcase
	end

	always @(*) begin // set color for each signal (depends on state)
		case (state)
			S0: begin
				highwaySignal = red;
				farmSignal = red;
			end
			S1: begin
				highwaySignal = green;
				farmSignal = red;
			end
			S6: begin
				highwaySignal = green;
				farmSignal = red;
			end
			S2: begin
				highwaySignal = yellow;
				farmSignal = red;
			end
			S3: begin
				highwaySignal = red;
				farmSignal = red;
			end
			S4: begin
				highwaySignal = red;
				farmSignal = green;
			end
			S7: begin
				highwaySignal = red;
				farmSignal = green;
			end
			S5: begin
				highwaySignal = red;
				farmSignal = yellow;
			end
		endcase
	end

	always @(posedge Clk) begin // reset only occurs on clock edge
		if (Rst)
			state <= S0;
		else
			state <= nextState;
	end
endmodule
