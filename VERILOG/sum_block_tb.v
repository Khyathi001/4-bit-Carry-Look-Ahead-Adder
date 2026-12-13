module sum_block_tb;
    reg C_0;
    reg [3:0] C, P;
    wire [3:0] Sf;

    sum_block uut (
        .C_0(C_0),
        .C(C),
        .P(P),
        .Sf(Sf)
    );

    initial begin
            $dumpfile("sum_block_tb.vcd"); 
        $dumpvars(0, sum_block_tb);   
        $monitor("Time: %0t |C: %b | C_0: %b |  P: %b | Sf: %b", $time, C, C_0, P, Sf);

        C_0 = 0;
        C = 4'b0000;
        P = 4'b0000;
        #10;

        C_0 = 1;
        C = 4'b1001;
        P = 4'b1010;
        #10;

        C_0 = 0;
        C = 4'b1100;
        P = 4'b1111;
        #10;

        C_0 = 1;
        C = 4'b0110;
        P = 4'b0101;
        #10;

        $finish;
    end
endmodule
