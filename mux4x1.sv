`timescale 1ns/10ps

module mux4x1 (in, out, sel);
	output logic out;
	
	input logic [3:0] in;
	input logic [1:0] sel;
	
	logic inv_s0, inv_s1;
	logic tempA_B, tempC_D;
	
	mux2x1 muxA_B(.inA(in[0]), .inB(in[1]), .out(tempA_B), .s0(sel[0]));
	mux2x1 muxC_D(.inA(in[2]), .inB(in[3]), .out(tempC_D), .s0(sel[0]));
	mux2x1 combine_mux(.inA(tempA_B), .inB(tempC_D), .out(out), .s0(sel[1]));
	
endmodule

module mux4x1_testbench();
	logic out;
	
	logic [3:0] in;
	logic [1:0] sel;

	mux4x1 (.in(in), .out(out), .sel(sel));
	
	initial begin 
		for (int i = 0; i < 4; i++) begin
			sel = i;
			
			for (int j = 0; j < 16; j++) begin
				in = j;
				#20;
			end
		end
		$finish;
	end
endmodule 