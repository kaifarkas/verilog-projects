`timescale 1ns / 1ps
`default_nettype none

module two_four_decoder(
    input wire [1:0] W,
    input wire En,
    output reg [3:0] Y // Y is 4-bit output of type reg so it can be modified by the always block
    );
    
    always @(En or W)
        begin
            if (En == 1'b1) // only runs when enable is high
                case(W) // selects based on W
                    2'b00: Y = 4'b0001;
                    2'b01: Y = 4'b0010;
                    2'b10: Y = 4'b0100;
                    2'b11: Y = 4'b1000;
                endcase
                
            else // if enable false
                Y = 4'b0000; // disables all outputs
        end
        
endmodule
