`timescale 1ns / 1ps
`default_nettype none

module four_two_encoder(
    input wire [3:0] W,
    output wire zero, // true if all inputs are false
    output reg [1:0] Y // makes 2-bit output of type reg Y
);
    
    assign zero = (W == 4'b0000); // assigns W to 0000 if no inputs are provided
    
    // behavioral code:
    always @(W) // block triggers when W changes
        begin
            case (W) // selects based on W
                4'b0001 : Y = 2'b00; // when W[0] is active
                4'b0010 : Y = 2'b01; // when W[1] is active
                4'b0100 : Y = 2'b10; // when W[2] is active
                4'b1000 : Y = 2'b11; // when W[3] is active
                
                default : Y = 2'bXX; // handles any inputs that were not taken care of
                // 2'bXX means 2 bits of don't cares
            endcase
        end
endmodule
