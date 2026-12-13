`ifndef CLA_BLOCK_V
`define CLA_BLOCK_V

module cla_block(P, G, C_0, C);
    input [3:0] P, G; 
    input C_0;       
    output [3:0] C;   

    wire w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11;

    // C0 = P0*C0 + G0
    and (w1, P[0], C_0);
    or  (C[0], w1, G[0]);

    // C1 = P1*P0*C0 + P1*G0 + G1
    and (w2, P[1], P[0], C_0);
    and (w3, P[1], G[0]);
    or  (C[1], w2, w3, G[1]);

    // C2 = P2*P1*P0*C0 + P2*P1*G0 + P2*G1 + G2
    and (w4, P[2], P[1], P[0], C_0);
    and (w5, P[2], P[1], G[0]);
    and (w6, P[2], G[1]);
    or  (C[2], w4, w5, w6, G[2]);

    // C3 = P3*P2*P1*P0*C0 + P3*P2*P1*G0 + P3*P2*G1 + P3*G2 + G3
    and (w7, P[3], P[2], P[1], P[0], C_0);
    and (w8, P[3], P[2], P[1], G[0]);
    and (w9, P[3], P[2], G[1]);
    and (w10, P[3], G[2]);
    or  (C[3], w7, w8, w9, w10, G[3]);
endmodule

`endif
