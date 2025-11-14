`timescale 1ns/10ps

module mux8x1 (in, out, sel);
	output logic out;
	
	input logic [7:0] in;
	input logic [2:0] sel;
	
	logic tempA_D, tempE_H;
	
	mux4x1 muxA_D(.in(in[3:0]), .out(tempA_D), .sel(sel[1:0]));
	mux4x1 muxE_H(.in(in[7:4]), .out(tempE_H), .sel(sel[1:0]));
	
	mux2x1 combine_mux(.inA(tempA_D), .inB(tempE_H), .out(out), .s0(sel[2]));
endmodule 

module mux8x1_testbench();
	logic out;
	
	logic [7:0] in;
	logic [2:0] sel;
	
	mux8x1 dut (.in, .out, .sel);
	
	initial begin 
		for (int i = 0; i < 3; i++) begin 
			sel = i;
			
			for(int j = 0; j < 8; j++) begin
				in = j;
				#20;
			end
		end
		$finish;
	end
endmodule
