`timescale 1ns / 1ps
`default_nettype none

module priority_encoder(
    input wire [3:0] W,
    output wire zero, // true if all inputs are false
    output reg [1:0] Y // makes 2-bit output of type reg Y
);
    
    assign zero = (W == 4'b0000); // assigns W to 0000 if no inputs are provided
    
    // behavioral code:
    always @(W) // block triggers when W changes
        begin
            casex (W) // selects based on W
                4'b0001 : Y = 2'b00; 
                4'b001X : Y = 2'b01; // this covers 4'b0010 and 4'b0011 since don't care about W[0]
                4'b01XX : Y = 2'b10; 
                4'b1XXX : Y = 2'b11; // W[3] prioritized since we don't care about others
                
                default : Y = 2'bXX; // handles any any cases not listed above
            endcase
        end
endmodule
