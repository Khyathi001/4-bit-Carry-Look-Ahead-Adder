
module png_block_tb;
    reg [3:0] Af, Bf;
    wire [3:0] P, G;

    png_block uut (
        .Af(Af),
        .Bf(Bf),
        .P(P),
        .G(G)
    );

    initial begin
        Af = 4'b0000; Bf = 4'b0000; #10;
        Af = 4'b1010; Bf = 4'b0101; #10;
        Af = 4'b1111; Bf = 4'b1111; #10;
        Af = 4'b1101; Bf = 4'b0110; #10;
        Af = 4'b1011; Bf = 4'b1110; #10;
        $finish;
    end

    initial begin
        $dumpfile("png_block_tb.vcd"); 
        $dumpvars(0, png_block_tb);   
        $monitor("Time=%0t | Af=%b | Bf=%b | P=%b | G=%b", $time, Af, Bf, P, G);
    end
endmodule
