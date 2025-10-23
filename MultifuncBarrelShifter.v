module MultifuncBarrelShifter(
	input wire [7:0] a,
	input wire [2:0] amt,
	input wire lr,
	output reg [7:0] y
);

	reg [7:0] s0, s1;

	always @*
		if(lr) begin
			s0 = amt[0] ? {a[0], a[7:1]} : a;
			s1 = amt[1] ? {s0[1:0], s0[7:2]} : s0;
			y = amt[2] ? {s1[3:0], s1[7:4]} : s1;
		end else begin
			s0 = amt[0] ? {a[6:0], a[7]} : a;
			s1 = amt[1] ? {s0[5:0], s0[7:6]} : s0;
			y = amt[2] ? {s1[3:0], s1[7:4]} : s1;
		end

endmodule	