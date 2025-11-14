`timescale 1ns/10ps

module fullAdder (Cin, A, B, Sum, Cout);
	input logic A, B, Cin;
	output logic Sum, Cout;
	
	logic xr;
	logic andAB;
	logic andC;
	
	xor #0.05 (xr, A, B);
	xor #0.05 (Sum, xr, Cin); //A xor B xor C = sum
	and #0.05 (andAB, A, B);
	and #0.05 (andC, xr, Cin); 
	or #0.05 (Cout ,andC, andAB); // Cin(A xor B) + AB = Cin
endmodule 

module fullAdder_testbench();
	logic A, B, Cin;
	logic Sum, Cout;
	
	
	fullAdder dut (.Cin, .A, .B, .Sum, .Cout);
	
	initial begin 
		A = 1'b0; B = 1'b0; Cin = 1'b0; #50; // Sum = 0, Cout = 0
		A = 1'b0; B = 1'b1; Cin = 1'b0; #50; // Sum = 1, Cout = 0
		A = 1'b1; B = 1'b0; Cin = 1'b0; #50; // Sum = 1, Cout = 0
		A = 1'b1; B = 1'b1; Cin = 1'b0; #50; // Sum = 0, Cout = 1
		A = 1'b0; B = 1'b0; Cin = 1'b1; #50; // Sum = 1, Cout = 0
		A = 1'b0; B = 1'b1; Cin = 1'b1; #50; // Sum = 0, Cout = 1
		A = 1'b1; B = 1'b0; Cin = 1'b1; #50; // Sum = 0, Cout = 1
		A = 1'b1; B = 1'b1; Cin = 1'b1; #50;	// Sum = 1, Cout = 1
	end
endmodule 
