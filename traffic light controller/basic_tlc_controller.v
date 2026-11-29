`timescale 1ns / 1ps
`default_nettype none

// traffic light controller FSM
// highwaySignal and farmSignal depends on the state
// RstCount depends on current state and Count input
// 11 is green, 10 is yellow, 01 is red
// Since the clock is 50 MHZ, each second is 50,000,000 cycles
module tlc_fsm(
	output reg [2:0] state, // current state, used for debugging
	output reg RstCount, // restarts external counter (always block)
	output reg [1:0] highwaySignal, farmSignal, 
	input wire [30:0] Count, // n = 30 means 31-bit counter (from pre-lab)
	input wire Clk, Rst // clock and reset
);

	// traffic light colors
	parameter [1:0] green = 2'b11, yellow = 2'b10, red = 2'b01;

// state signal parameters
parameter [2:0] S0 = 3'd0, // when highway is red, farm is red
			S1 = 3'd1, // when highway is green, farm is red
			S2 = 3'd2, // when highway is yellow, farm is red
			S3 = 3'd3, // when highway is red, farm is red
			S4 = 3'd4, // when highway is red, farm is green
			S5 = 3'd5; // when highway is red, farm is yellow
	
	reg [2:0] nextState;

	// next state and RstCount (for 50000000 cycles per second)
	// cycles need a -1 because the counter starts counting at 0
	always @(*) begin
		nextState = state;
		RstCount = 1'b0; // start on red, s0
		case (state)
			S0: if (Count == (50000000 - 1))    
begin 
nextState = S1; 
RstCount = 1'b1; 
end
            		S1: if (Count == (30*50000000 - 1)) 
begin 
nextState = S2; 
RstCount = 1'b1; 
end
            		S2: if (Count == (3*50000000 - 1))  
begin 
nextState = S3; 
RstCount = 1'b1; 
end
            		S3: if (Count == (50000000 - 1))    
begin 
nextState = S4; 
RstCount = 1'b1; 
end
            		S4: if (Count == (15*50000000 - 1)) 
begin 
nextState = S5; 
RstCount = 1'b1; 
end
           			S5: if (Count == (3*50000000 - 1))  
begin 
nextState = S0; 
RstCount = 1'b1; 
end
		endcase
	end

	always @(*) begin // set color for each signal (depends on state)
		case (state)
S0:      
begin 
highwaySignal = red;    
farmSignal = red;    
end
            		S1:      
begin 
highwaySignal = green;  
farmSignal = red;    
end
            		S2:      
begin 
highwaySignal = yellow; 
farmSignal = red;    
end
            		S3:      
begin 
highwaySignal = red;    
farmSignal = red;    
end
            		S4:      
begin 
highwaySignal = red;    
farmSignal = green;  
end
            		S5:      
begin 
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
