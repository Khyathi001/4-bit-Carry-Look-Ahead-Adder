`ifndef PNG_BLOCK_V
`define PNG_BLOCK_V

module png_block(Af, Bf, P, G);
    input [3:0] Af, Bf;
    output [3:0] P, G;

    xor (P[0], Af[0], Bf[0]);
    xor (P[1], Af[1], Bf[1]);
    xor (P[2], Af[2], Bf[2]);
    xor (P[3], Af[3], Bf[3]);

    and (G[0], Af[0], Bf[0]);
    and (G[1], Af[1], Bf[1]);
    and (G[2], Af[2], Bf[2]);
    and (G[3], Af[3], Bf[3]);
endmodule

`endif
