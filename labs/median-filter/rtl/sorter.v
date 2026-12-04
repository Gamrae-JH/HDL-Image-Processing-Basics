module SORTER(
				input						clk,
				input						rst,
				input				[7:0]	A,
				input				[7:0]	B,

				output		reg		[7:0]	MIN,
				output		reg		[7:0]	MAX
			);



always@(posedge clk or negedge rst)begin
	if(!rst)
		MIN	<=	8'b0;
	else begin
		if(A<B)
			MIN	<=	A;
		else
			MIN	<=	B;
	end
end

always@(posedge clk or negedge rst)begin
	if(!rst)
		MAX	<=	8'b0;
	else begin
		if(A<B)
			MAX	<=	B;
		else
			MAX	<=	A;
	end
end

endmodule

