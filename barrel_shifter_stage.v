module barrel_shifter_range(
	input wire [7:0] a,
	input wire [2:0] amt,
	output wire [7:0] y
);

	//amt = m2m1m0 --> m2*2^2 + m1*2 + m0
	
	wire [7:0] s0, s1;
	
	assign s0 = amt[0] ? {a[0], a[7:1]} : a;		
	assign s1 = amt[1] ? {s0[1:0], s0[7:2]} : s0; 
	assign s2 = amt[2] ? {s1[3:0], s1[7:4]} : s1;
	
endmodule	