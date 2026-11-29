`timescale 1ns / 1ps
`default_nettype none

// based on figure 3 from the lab manual
// block carry-lookahead unit, which is used in 2-level carry-lookahead adder
// similar to figure 1 CLAU, but instead of c4, it makes a block generate G* and block propagate P*

module block_carry_lookahead_unit(G_star, P_star, C, G, P, C0);
    output wire G_star, P_star; 	// Block generate and propagate
    output wire [3:1] C;              // c3, c2, c1
    input  wire [3:0] G, P;           // generates and propagates
    input  wire C0;                // input carry

    // G*, equation 12
    assign #4 G_star = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]);

    // P*, equation 13
    assign #2 P_star = P[3] & P[2] & P[1] & P[0];

    // internal carries, based on equations 6-8
    assign #4 C[1] = G[0] | (P[0] & C0);
    assign #4 C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C0);
    assign #4 C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & C0);
endmodule