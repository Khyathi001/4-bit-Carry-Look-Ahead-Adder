`ifndef CLA_ADDER_V
`define CLA_ADDER_V

`include "dff.v"
`include "sum_block.v"
`include "cla_block.v"
`include "png_block.v"

module cla_adder(clk, A, B, C0, C, S, C_4);
    input clk;
    input [3:0] A, B;
    input C0;
    output [3:0] C, S;
    output C_4;

    wire [3:0] P, G, Af, Bf, Sf;
    wire C_0;

    dff ff1(clk, A[0], Af[0]);
    dff ff2(clk, A[1], Af[1]);
    dff ff3(clk, A[2], Af[2]);
    dff ff4(clk, A[3], Af[3]);

    dff ff5(clk, B[0], Bf[0]);
    dff ff6(clk, B[1], Bf[1]);
    dff ff7(clk, B[2], Bf[2]);
    dff ff8(clk, B[3], Bf[3]);

    dff ff9(clk, C0, C_0);

    png_block png_inst(Af, Bf, P, G);

    cla_block cla_inst(P, G, C_0, C);

    sum_block sum_inst(C_0, C, P, Sf);

    dff ff10(clk, Sf[0], S[0]);
    dff ff11(clk, Sf[1], S[1]);
    dff ff12(clk, Sf[2], S[2]);
    dff ff13(clk, Sf[3], S[3]);

    dff ff18(clk, C[3], C_4);

endmodule

`endif
