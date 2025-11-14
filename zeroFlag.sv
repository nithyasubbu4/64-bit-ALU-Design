
`timescale 1ns/10ps

module zeroFlag(result, isZero);
	input logic [63:0] result; 
	output logic isZero;
	
	logic zero1, zero2, zero3, zero4; 
	
	nor16x1 nor1 (.in(result[15:0]), .out(zero1));
	nor16x1 nor2 (.in(result[31:16]), .out(zero2));
	nor16x1 nor3 (.in(result[47:32]), .out(zero3));
	nor16x1 nor4 (.in(result[63:48]), .out(zero4));
	
	and #0.05 and1(isZero, zero1, zero2, zero3, zero4);
endmodule 

module zeroFlag_testbench();
	logic [63:0] result; 
	logic isZero;
	
	zeroFlag dut (.result, .isZero);
	
	initial begin 
		result = 64'b1; #50; //isZero = 0
		result = 64'b0; #50; //isZero = 1
		result = 64'h0000000020202000; #50; //isZero = 0
	end
endmodule 

