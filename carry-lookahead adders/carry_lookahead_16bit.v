`timescale 1ns / 1ps
`default_nettype none

// top level module for 16-bit, 2-level carry-lookahead adder (figure 2)
// data goes from g/p unit -> 4 BCLAUs (block G*, P*) -> CLAU (c4, c8, c12, c16) -> BCLAUS (remaining carries) -> summation unit

module carry_lookahead_16bit(Cout, S, X, Y, Cin);
    // structural Verilog
    output wire Cout;        // C16 for 16-bit adder
    output wire [15:0] S;    // final 16 bit sum vector
    input wire [15:0] X, Y; // the 16-bit addends
    input wire Cin;       // input carry

    wire [16:0] C;           // 17-bit carry vector
    wire [15:0] P, G;        // Generate and propagate vectors
    wire [3:0] P_star, G_star; 		// block gens and propagates

    // hook up input and output carry to our internal carry signals
    assign C[0] = Cin;
    assign Cout = C[16];

    // sub-modules (as shown in Figure 2)

    // g/p unit (will need to expand g/p unit to 16 bits)
    generate_propagate_unit GPU (.G(G), .P(P), .X(X), .Y(Y));

    // bits 3 to 0, carry-in is c0, produces c1 to c3 and G*0/P*0
    block_carry_lookahead_unit BCLAU0(
        .G_star (G_star[0]),
        .P_star (P_star[0]),
        .C      (C[3:1]),
        .P      (P[3:0]),
        .G      (G[3:0]),
        .C0     (C[0])
    );

    // BCLAU1: bits 7 to 4, carry-in is c4, produces c5 thru c7
    block_carry_lookahead_unit BCLAU1(
        .G_star (G_star[1]),
        .P_star (P_star[1]),
        .C      (C[7:5]),
        .P      (P[7:4]),
        .G      (G[7:4]),
        .C0     (C[4])
    );

    // BCLAU2: bits 11 to 8, carry-in is c8, produces c9 thru c11
    block_carry_lookahead_unit BCLAU2(
        .G_star (G_star[2]),
        .P_star (P_star[2]),
        .C      (C[11:9]),
        .P      (P[11:8]),
        .G      (G[11:8]),
        .C0     (C[8])
    );

    // BCLAU3: bits 15 to 12, carry-in is c12, produces c13 thru c15
    block_carry_lookahead_unit BCLAU3(
        .G_star (G_star[3]),
        .P_star (P_star[3]),
        .C      (C[15:13]),
        .P      (P[15:12]),
        .G      (G[15:12]),
        .C0     (C[12])
    );

    // Second-level CLAU: combines the block G*/P* to make the block carries c4, c8, c12, c16
    carry_lookahead_unit CLAU(
        .C({C[16], C[12], C[8], C[4]}),  // concatenation: bit 4 = c16 ... bit 1 = c4
        .G(G_star),
        .P(P_star),
        .C0(C[0])
    );

    // sum bits s15 thru s0 use carries c15 thru c0
    // will need to expand summation unit to 16 bits
    summation_unit SU (.S(S), .P(P), .C(C[15:0]));
endmodule