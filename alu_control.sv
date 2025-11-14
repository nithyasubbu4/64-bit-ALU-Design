`timescale 1ns/10ps

module alu_control (a, b, Cin, sel, Cout, out);
	input logic a, b, Cin;
	input logic [2:0] sel;
	output logic Cout, out;
	
	logic addValue, andValue, orValue, xorValue;
	
	//finds the different results that could be the result for and, or, xor conditions 
	and #0.05 (andValue, a, b);
	or #0.05 (orValue, a, b);
	xor #0.05 (xorValue, a, b);
	
	//finds the add/sub value, here the value passed in is already been flipped and added 1 to 
	//so you don't need to worry about the add/sub case
	fullAdder addValues (.Cin(Cin), .A(a), .B(b), .Sum(addValue), .Cout(Cout));
		
	//mux selects the correct operation based on the control(sel) values 
	mux8x1 mux8 (.in({1'b0, xorValue, orValue, andValue, addValue, addValue, 1'b0, b}), 
						.out(out), .sel(sel[2:0]));
endmodule 


module alu_control_testbench();
	logic a, b, Cin;
	logic [2:0] sel;
	logic Cout, out;
	
		
	alu_control dut (.a, .b, .Cin, .sel, .Cout, .out);
	
	initial begin
	
		//for sel values that aren't used (001, 111)
		a = 0; b = 1; Cin = 0; sel = 3'b001; #50; //out = 0, cout = N/A
		a = 0; b = 1; Cin = 0; sel = 3'b111; #50; //out = 0, cout = N/A

		//for pass B
		a = 0; b = 1; Cin = 0; sel = 3'b000; #50; //out = 1, cout = 0
		a = 0; b = 1; Cin = 1; sel = 3'b000; #50; //out = 1, cout = 0
		
		//for result = A + B and A - B
		a = 0; b = 0; Cin = 0; sel = 3'b010; #50; //out = 0, cout = 0
		a = 0; b = 0; Cin = 1; sel = 3'b010; #50; //out = 1, cout = 0
		a = 0; b = 1; Cin = 0; sel = 3'b010; #50; //out = 1, cout = 0	
		a = 0; b = 1; Cin = 1; sel = 3'b010; #50; //out = 0, cout = 1
		a = 1; b = 0; Cin = 0; sel = 3'b010; #50; //out = 1, cout = 0
		a = 1; b = 0; Cin = 1; sel = 3'b010; #50; //out = 0, cout = 1
		a = 1; b = 1; Cin = 0; sel = 3'b010; #50; //out = 0, cout = 1
		a = 1; b = 1; Cin = 1; sel = 3'b010; #50; //out = 1, cout = 1
		
		
		//result = bitwise A & B
		a = 0; b = 0; Cin = 0; sel = 3'b100; #50; //out = 0, cout = N/A
		a = 0; b = 1; Cin = 0; sel = 3'b100; #50; //out = 0, cout = N/A
		a = 1; b = 0; Cin = 0; sel = 3'b100; #50; //out = 0, cout = N/A
		a = 1; b = 1; Cin = 0; sel = 3'b100; #50; //out = 1, cout = N/A
		
		//result = bitwise A | B
		a = 0; b = 0; Cin = 0; sel = 3'b101; #50; //out = 0, cout = N/A
		a = 0; b = 1; Cin = 0; sel = 3'b101; #50; //out = 1, cout = N/A
		a = 1; b = 0; Cin = 0; sel = 3'b101; #50; //out = 1, cout = N/A
		a = 1; b = 1; Cin = 0; sel = 3'b101; #50; //out = 1, cout = N/A
		
		//result = bitwise A XOR B
		a = 0; b = 0; Cin = 0; sel = 3'b110; #50; //out = 0, cout = N/A
		a = 0; b = 1; Cin = 0; sel = 3'b110; #50; //out = 1, cout = N/A
		a = 1; b = 0; Cin = 0; sel = 3'b110; #50; //out = 1, cout = N/A
		a = 1; b = 1; Cin = 0; sel = 3'b110; #50; //out = 0, cout = N/A
		
	end		
endmodule



	