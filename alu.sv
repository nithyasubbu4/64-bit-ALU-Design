`timescale 1ns/10ps

module alu (A, B, cntrl, result, negative, zero, overflow, carry_out);
	input logic		[63:0]	A, B;
	input logic		[2:0]		cntrl;
	output logic	[63:0]	result;
	output logic	negative, zero, overflow, carry_out;
	
	// new_b Will be B or ~B depending on operation diff by cntrl
	logic [63:0] flipBits, new_b; 
	logic [64:0] CoutValues;
	
	//assigns the cntrl[0] to the CouutValue[0] as cntrl[0] tells us add/sub for flip
	assign CoutValues[0] = cntrl[0];
	
	
	//invert all bits
	genvar k;
	generate
		for (k = 0; k < 64; k++) begin: invertBits
			not #0.05 (flipBits[k], B[k]);
		end
	endgenerate
	
	//using a mux and the cntrl[0] as the select bit pick the inverted B or regular B and 
	//add it to a the new_b 
	genvar j;
	generate
		for (j = 0; j < 64; j++) begin: whichB
			mux2x1 select (.inA(B[j]), .inB(flipBits[j]), .out(new_b[j]), .s0(cntrl[0]));
		end
	endgenerate
	
	//since the first bit doesn't have a Cin value we need to manually input that value
	//Cin is CoutValues where the first bit is the cntrl[0] bits value since 010 and 011 
	//diff the subtract and add values
	alu_control firstBit (.a(A[0]), .b(new_b[0]), .Cin(CoutValues[0]), .sel(cntrl[2:0]),
                      .Cout(CoutValues[1]), .out(result[0]));
	
	//adds to the alu starting from 2 to 64th bit using the previous CoutValue as the new 
	//Cin value and storing the Cout values in a 65 bit register 
	genvar i;
	generate 
		for(i = 1; i < 64; i++) begin: createAlu
			alu_control eachAlu (.a(A[i]), .b(new_b[i]), .Cin(CoutValues[i]), .sel(cntrl), 
										.Cout(CoutValues[i + 1]), .out(result[i]));
		end
	endgenerate
	
	//zero flag, if result's 64th bit is 1 the value is neg if 64th bit is 0 it is pos	
	zeroFlag z1 (.result(result), .isZero(zero));
	
	//negflag
	assign negative = result[63];
	
	//carry out flag
	assign carry_out = CoutValues[64];
	
	//overflow flag
	xor #0.05 (overflow, CoutValues[63], CoutValues[64]); //Cout 64 is the latest Cin value while 65 is the carryout value
endmodule
			
