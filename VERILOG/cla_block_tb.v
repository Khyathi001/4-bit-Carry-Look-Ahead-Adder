

module cla_block_tb;
    reg [3:0] P, G;
    reg C_0;
    wire [3:0] C;

    cla_block uut (
        .P(P),
        .G(G),
        .C_0(C_0),
        .C(C)
    );

    initial begin
        P = 4'b0000; G = 4'b0000; C_0 = 0; #10;
        P = 4'b1111; G = 4'b0000; C_0 = 1; #10;
        P = 4'b0011; G = 4'b0100; C_0 = 0; #10;
        P = 4'b0110; G = 4'b1110; C_0 = 1; #10;
        P = 4'b1001; G = 4'b0100; C_0 = 0; #10;

        $finish;
    end

    initial begin
        $dumpfile("cla_block_tb.vcd"); 
        $dumpvars(0, cla_block_tb);   
        $monitor("Time=%0t | P=%b | G=%b | C_0=%b | C=%b", $time, P, G, C_0, C);
    end
endmodule
