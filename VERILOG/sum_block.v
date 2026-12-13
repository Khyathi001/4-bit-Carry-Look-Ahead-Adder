`ifndef SUM_BLOCK_V
`define SUM_BLOCK_V

module sum_block(C_0, C, P, Sf);
    input C_0;
    input [3:0] C, P; 
    output [3:0] Sf;

    xor (Sf[0], P[0], C_0);   
    xor (Sf[1], P[1], C[0]);  
    xor (Sf[2], P[2], C[1]);  
    xor (Sf[3], P[3], C[2]);  
endmodule

`endif
