module final_circuit_tb;
    reg clk;
    reg [3:0] A, B;
    reg C0;
    wire [3:0] C, S;
    wire C_4;

    cla_adder uut (
        .clk(clk),
        .A(A),
        .B(B),
        .C0(C0),
        .C(C),
        .S(S),
        .C_4(C_4)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("final_circuit_tb.vcd"); 
        $dumpvars(0, final_circuit_tb);   
        clk = 0;
        $monitor("Time=%0t | clk=%b | A=%b | B=%b | C0=%b | Sum=%b | Cout=%b", 
                  $time, clk, A, B, C0, S, C_4);

        C0 = 1;A = 4'b1100; B = 4'b0111; 
        #20;
        C0 = 0;A = 4'b1111; B = 4'b0001; 
        #20;
        C0 = 0;A = 4'b1110; B = 4'b0011; 
        #20;        
        C0 = 1; A = 4'b1010; B = 4'b0101; 
        #20;
        C0 = 0; A = 4'b1001; B = 4'b0110; 
        #20;
        C0 = 1; A = 4'b1101; B = 4'b0010; 
        #20;
        C0 = 0; A = 4'b1011; B = 4'b0100; 
        #20;
        C0 = 1; A = 4'b1000; B = 4'b1001; 
        #20;
        C0 = 0; A = 4'b1111; B = 4'b1110; 
        #20;
        C0 = 1; A = 4'b0111; B = 4'b1000; 
        #20;
        C0 = 0; A = 4'b0101; B = 4'b1010; 
        #20;
        C0 = 1; A = 4'b0011; B = 4'b0111; 
        #20;
        C0 = 0; A = 4'b0000; B = 4'b1111; 
        #20;



        $finish;
    end
endmodule


