`timescale 1ns / 1ps

module CLA_tb;
    reg clk;
    reg a4, a3, a2, a1;
    reg b4, b3, b2, b1;
    reg c0;
    wire s4, s3, s2, s1;
    wire c4;

    CLA uut (
        .clk(clk),
        .a1(a1), .a2(a2), .a3(a3), .a4(a4),
        .b1(b1), .b2(b2), .b3(b3), .b4(b4),
        .c0(c0),
        .s1(s1), .s2(s2), .s3(s3), .s4(s4),
        .c4(c4)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("CLA_tb.vcd"); 
        $dumpvars(0, CLA_tb);
        clk = 0;
        $monitor("Time=%0t | clk=%b | a4=%b, a3=%b, a2=%b, a1=%b | b4=%b, b3=%b, b2=%b, b1=%b | c0=%b | s4=%b, s3=%b, s2=%b, s1=%b | c4=%b", 
                 $time, clk, a4, a3, a2, a1, b4, b3, b2, b1, c0, s4, s3, s2, s1, c4);

        c0 = 0; a4 = 1; a3 = 0; a2 = 0; a1 = 0; b4 = 1; b3 = 0; b2 = 0; b1 = 0;
        #20;
        c0 = 1; a4 = 1; a3 = 1; a2 = 0; a1 = 1; b4 = 1; b3 = 0; b2 = 1; b1 = 1;
        #20;
        c0 = 0; a4 = 1; a3 = 1; a2 = 1; a1 = 1; b4 = 0; b3 = 0; b2 = 0; b1 = 0;
        #20;
        c0 = 1; a4 = 0; a3 = 1; a2 = 0; a1 = 0; b4 = 1; b3 = 1; b2 = 0; b1 = 1;
        #20;
        c0 = 0; a4 = 0; a3 = 0; a2 = 1; a1 = 1; b4 = 0; b3 = 1; b2 = 1; b1 = 1;
        #20;
        c0 = 1; a4 = 1; a3 = 1; a2 = 0; a1 = 0; b4 = 1; b3 = 1; b2 = 1; b1 = 0;
        #20;
        c0 = 0; a4 = 1; a3 = 1; a2 = 1; a1 = 0; b4 = 0; b3 = 1; b2 = 1; b1 = 1;
        #20;
        c0 = 1; a4 = 0; a3 = 1; a2 = 0; a1 = 1; b4 = 1; b3 = 0; b2 = 0; b1 = 1;
        #20;
        c0 = 0; a4 = 1; a3 = 1; a2 = 0; a1 = 0; b4 = 0; b3 = 0; b2 = 1; b1 = 1;
        #20;
        c0 = 1; a4 = 0; a3 = 1; a2 = 1; a1 = 1; b4 = 1; b3 = 0; b2 = 1; b1 = 0;
        #20;

        $finish;
    end
endmodule
