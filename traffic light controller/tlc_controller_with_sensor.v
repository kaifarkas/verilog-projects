`timescale 1ns / 1ps
`default_nettype none

// top level traffic light controller part 2 (with farm road sensor)
module tlc_controller_ver2(
	output wire [1:0] highwaySignal, farmSignal, // connected to LEDs, 4-bits in total
	output wire [3:0] JB, // output state, used for debugging
	input wire Clk,
	input wire Rst, // triggered with BTN0
	input wire farmSensor // will be tested using BTN1
);

	wire RstSync; // resets after synchronization
	wire farmSensorSync; // sensor after synchronization
	wire RstCount; // signal obtained from fsm
	reg [30:0] Count;

	assign JB[3] = RstCount; // uses highest debugging bit for Reset Count

	synchronizer SYNC(RstSync, Rst, Clk);
	synchronizer SYNC_SENSOR(farmSensorSync, farmSensor, Clk); // sensor is synchronized too

	// instantiate fsm
	tlc_fsm FSM(
		.state(JB[2:0]), // wire states up to JB
		.RstCount(RstCount),
		.highwaySignal(highwaySignal),
		.farmSignal(farmSignal),
		.Count(Count),
		.farmSensor(farmSensorSync),
		.Clk(Clk),
		.Rst(RstSync)
	);

	// counter with asynchronous reset
	// reset sync can trigger this always block
	always @(posedge Clk or posedge RstSync) begin
		if (RstSync || RstCount) begin
			Count <= 31'b0;
		end
		else begin
			Count <= Count + 1;
		end
	end
endmodule
