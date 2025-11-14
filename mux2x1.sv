`timescale 1ns/10ps

module mux2x1 (inA, inB, out, s0);
	output logic out;
	input logic inA;
	input logic inB;
	input logic s0;
	
	logic inv_s0;
	logic tempA;
	logic tempB;
	
	not #0.05 notS(inv_s0, s0);
	and #0.05 (tempA, inv_s0, inA);
	and #0.05 (tempB, s0, inB);
	or #0.05 (out, tempA, tempB);
endmodule 

module mux2x1_testbench ();
	logic out;
	logic inA;
	logic inB;
	logic s0;
	
	mux2x1 dut(.inA, .inB, .out, .s0);
	
	initial begin 
		inA = 0; inB = 0; s0 = 0; #20; //out: 0 sel: inA
		inA = 0; inB = 0; s0 = 1; #20; //out: 0 sel: inB
		inA = 0; inB = 1; s0 = 0; #20; //out: 0 sel: inA
		inA = 0; inB = 1; s0 = 1; #20; //out: 1 sel: inB
		inA = 1; inB = 0; s0 = 0; #20; //out: 1 sel: inA
		inA = 1; inB = 0; s0 = 1; #20; //out: 0 sel: inB
		inA = 1; inB = 1; s0 = 0; #20; //out: 1 sel: inA
		inA = 1; inB = 1; s0 = 1; #20; //out: 1 sel: inB 
	end 
endmodule 

		