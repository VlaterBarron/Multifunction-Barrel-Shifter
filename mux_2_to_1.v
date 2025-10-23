module mux_2_to_1
#(parameter N = 16)
(
	input wire [N-1:0] a, b,
	input sel,
	output wire [N-1:0] y
);

	assign y = sel ? b : a;

endmodule	