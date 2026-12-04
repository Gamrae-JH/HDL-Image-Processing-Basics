
module tb_top();

////////// clock period //////////
parameter period = 26.936;	// 37.125 MHz
//////////////////////////////////

////////// input data //////////
integer			i;
// pixel data
reg		[7:0]	Data_in[0:262143];	// 512*512 영상 크기
// count for line & frame signal
reg		[18:0]	fcnt;		// for frame valid	( 512*512 = 262144 = 325584 - 612*20 - 100*512 ) ( 0~325583 Counter : 19bit )
reg		[9:0]	lcnt;		// for line valid	( 100 + 512 = 612.  0~611 Counter : 10bit )
////////////////////////////////

////////// signal for result //////////
integer outpgm_1 = 0;
// line index
reg		[8:0] col;			// 0~511 Counter : 9bit (1_1111_1111)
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
wire	[7:0]	MED;

////////// average filter module instantiation //////////
top top_u0(
.rst(rst),
.clk(clk),
.fval(fval),
.lval(lval),
.Y(Y),

.ofval(ofval),
.olval(olval),
.MED(MED)
);	
/////////////////////////////////////////

////////// testbench scenario //////////
initial  begin
	outpgm_1 = $fopen("outpgm_1.pgm");
	$fwrite (outpgm_1, "P2\n512 512\n255\n");
	
	$readmemh("noise.txt", Data_in, 0, 262143);	// 512*512	

	clk		<=	1'b1;
	rst	<=	1'b0;
	repeat(9) @(posedge clk);
	rst	<=	1'b1;
	repeat(12240) @(posedge clk);
	
	while(1) begin
		repeat(1) @(posedge clk);

		if(!ofval && !olval) begin
			$fclose(outpgm_1);
			$stop;
		end
	end

//    repeat(313344) @(posedge clk);
    $fclose(outpgm_1);
    $stop;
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
/////////////////////////////////////

////////// output data //////////
always @(posedge clk or negedge rst)
begin
	if(!rst) begin
		col <= 9'd0;
	end
	else begin
		if(ofval && olval) begin
			col <= col + 9'd1;		// 9'd511 = 9'b1_1111_1111
		end
		else begin
			col <= 9'd0;
		end
	end
end				

always @(posedge clk)
begin
	if(ofval && olval) begin
		if(col == 9'd511) begin
			$fwrite(outpgm_1, "%4d\n", MED);
		end
		else begin
			$fwrite(outpgm_1, "%4d", MED);
		end
	end
end

endmodule
