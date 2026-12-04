
module tb_top();

////////// clock period //////////
parameter period = 26.936;	// 37.125 MHz
//////////////////////////////////

////////// input data //////////
integer			i;
// pixel data
reg		[7:0]	Data_in[0:262143];
// count for line & frame signal
reg		[18:0]	fcnt;	// for frame valid
reg		[9:0]	lcnt;	// for line valid
////////////////////////////////

////////// signal for result //////////
integer outpgm = 0;
// line index
reg		[9:0] col;
//////////////////////////////////////////

////////// average filter module instance //////////
// input
reg				rst;
reg				clk;
reg				fval;
reg				lval;
reg		[7:0]	Y;

// output
wire			ofval;
wire			olval;
wire	[7:0]	avg;
///////////////////////////////////////////////////

////////// average filter module instantiation //////////
top top_u0(
.rst(rst),
.clk(clk),
.fval(fval),
.lval(lval),
.Y(Y),

.ofval(ofval),
.olval(olval),
.avg(avg)
);	

////////// testbench scenario //////////
initial  begin
	outpgm = $fopen("outImg.pgm");
	//"P2\n640 480\n255\n 는 pgm 파일의 헤더
	$fwrite (outpgm, "P2\n512 512\n255\n");
	
	$readmemh("lenna.txt", Data_in, 0, 262143);
	
	clk		<=	1'b1;
	rst	<=	1'b0;
	repeat(9) @(posedge clk);
	rst	<=	1'b1;
	// reset 신호가 비활성화 되고나서 픽셀이 입력되기 전까지 delay
	repeat(12240) @(posedge clk);
	
	while(1) begin
		repeat(1) @(posedge clk);

		if(!ofval && !olval) begin
			$fclose(outpgm);
			$stop;
		end
	end
end
////////////////////////////////////////

////////// input data //////////
// pixel clock
always begin
	#(period/2);
	clk <= ~clk;
end

// count for line valid
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		lcnt <= 10'd0;
	end
	else begin
		if(lcnt < 10'd611) begin
			lcnt <= lcnt + 10'd1;
		end
		else begin
			lcnt <= 10'd0;
		end
	end
end

// count for frame valid
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		fcnt <= 19'd0;
	end
	else begin
		if(fcnt < 19'd325583) begin
			fcnt <= fcnt + 19'd1;
		end
		else begin
			fcnt <= 19'd0;
		end
	end
end

// frame valid
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		fval <= 1'd0;
	end
	else begin
		if(fcnt < 19'd12239 || fcnt == 19'd325583) begin
			fval <= 1'd0;
		end
		else begin
			fval <= 1'd1;
		end
	end
end

// line valid
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		lval <= 1'b0;
	end
	else begin
		if(lcnt < 10'd99 || lcnt == 10'd611) begin
			lval <= 1'b0;
		end
		else begin
			lval <= 1'b1;
		end
	end
end

// pixel data
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		Y	<=	Data_in[0];
		i		<=	1;
	end
	else begin
		if(fval && lval) begin
			Y	    <=	Data_in[i];
			i		<=	i + 1;
		end
		else begin
			Y	<=	Y;
		end
	end
end

////////// output data //////////
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		col <= 9'd0;
	end
	else begin
		if(ofval && olval) begin
			col <= col + 9'd1;		// 9'd511 = 1_1111_1111이라서 한 줄로 구현해도 알아서 잘 작동!?
		end
		else begin
			col <= 9'd0;
		end
	end
end	

always @(posedge clk)
begin
	if(ofval && olval) begin
		if(col == 10'd511) begin
			$fwrite(outpgm, "%4d\n", avg);
		end
		else begin
			$fwrite(outpgm, "%4d", avg);
		end
	end
end
endmodule
