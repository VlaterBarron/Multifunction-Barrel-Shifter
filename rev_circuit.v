module rev_circuit
#(parameter N = 16)
(
	input wire [N-1:0] a,
	output wire [N-1:0] y
);

	genvar i;
	generate
		for(i = 0; i < N; i = i + 1) begin: reverse_loop
			assign y[i] = a[N-1-i];
		end
	endgenerate

endmodule	