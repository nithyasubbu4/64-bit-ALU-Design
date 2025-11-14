`timescale 1ns/1ps

module nor16x1(in, out);
	input logic [15:0] in;
	output logic out;

   nor #0.05 (out, in[0], in[1], in[2], in[3], 
				in[4], in[5], in[6], in[7], 
				in[8], in[9], in[10], in[11], 
				in[12], in[13], in[14], in[15]);
endmodule

module nor16x1_testbench();
	
    logic [15:0] in;
    logic out;

    nor16x1 dut (.in(in), .out(out));

    initial begin

        //out = 1
        in = 16'b0000000000000000; #50;

        //out = 0
        in = 16'b0000000000000001; #50;

        //out = 0
        in = 16'b1000000000000001; #50;

        //out = 0
        in = 16'b1111111111111111; #50;

        //out = 1
        in = 16'b0000000000000000; #50;

        $stop;
    end
endmodule