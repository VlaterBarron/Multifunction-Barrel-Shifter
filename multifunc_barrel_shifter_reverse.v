module multifunc_barrel_shifter_reverse
#(parameter N = 8) 
(
	input wire [N-1:0] a,
	input wire [2:0] amt,
	input wire lr,
	output wire y
);

	wire [N-1:0] rev_out1, shift_out, rev_out2, mux_out1;
	
	rev_circuit #(.N(N)) rev1(.a(a), .y(rev_out1));
	mux_2_to_1 #(.N(N)) mux1(.a(a), .b(rev_out1), .sel(lr), .y(mux_out1));
	right_shifter rght_shft(.a(mux_out1), .amt(amt), .y(shift_out));
	rev_circuit #(.N(N)) rev2(.a(shift_out), .y(rev_out2));
	mux_2_to_1 #(.N(N)) mux2(.a(shift_out), .b(rev_out2), .sel(lr), .y(y));

endmodule	