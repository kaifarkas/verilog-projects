`timescale 1ns / 1ps
`default_nettype none

// combines all of the previous modules
// clock divider -> 4:1 clock mux -> up-counter -> LEDs.
module top_level(LEDs, SWs, BTNs, FastClk);

    output wire [3:0] LEDs;     // 4-bit output that displays count, LEDs[2:0] = count, LEDs[3] = Carry2
    input  wire [1:0] SWs;      // selects one of the four slow clocks
    input  wire [1:0] BTNs;     // buttons, BTNs[0] = enable, BTNs[1] = reset
    input  wire FastClk;  // 1-bit input, takes clock signal from FPGA

    // intermediate nets
    wire [3:0] Clocks;  // four divided clocks from the clock divider
    reg SlowClk; // selected slow clock (reg since it is set in an always block)

    // behavioral 4:1 MUX
    always @(*)
        case (SWs) // SWs is 2-bit input, chooses the clocks
            2'b00: SlowClk = Clocks[0];   // fastest of the four options
            2'b01: SlowClk = Clocks[1];
            2'b10: SlowClk = Clocks[2];
            2'b11: SlowClk = Clocks[3];   // slowest of the four options
        endcase

    // up-counter here, driven by the selected slow clock.
    // counter only as three bits, fourth comes from carry
    up_counter my_upcounter(
        .Count (LEDs[2:0]),
        .Carry2(LEDs[3]),
        .En    (BTNs[0]),   // counts only while BTN0 is held
        .Clk   (SlowClk),
        .Rst   (BTNs[1])    // BTN1 resets the count to 0
    );

    // Clock divider produces the four slower clocks from the 125 MHz clock.
    clock_divider clk_div0(
        .ClkOut(Clocks), // takes slow clock from clock divider
        .ClkIn (FastClk) // gives FastClk from FPGA (125Mhz, too fast)
    );

endmodule