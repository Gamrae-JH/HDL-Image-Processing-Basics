`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module tb_top();

////////// clock period //////////
parameter period = 26.936;	// 37.125 MHz
//////////////////////////////////

////////// input data //////////
integer			i;
// pixel data
reg		[7:0]	Data_in[0:307199];		//512x512로 변경시 고려해야함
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
reg				nrst;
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
.nrst(nrst),
.clk(clk),
.fval(fval),
.lval(lval),
.Y(Y),

.ofval(ofval),
.olval(olval),
.avg(avg)
);	

initial  begin
	outpgm = $fopen("outImg.pgm");
	//"P2\n640 480\n255\n 는 pgm 파일의 헤더, 512x512의 lenna.txt로 변경할 것
	$fwrite (outpgm, "P2\n640 480\n255\n");
	
	$readmemh("input.txt", Data_in, 0, 307199);	//512x512로 변경시 고려해야함
	
	clk		<=	1'b1;
	nrst	<=	1'b0;
	repeat(9) @(posedge clk);
	nrst	<=	1'b1;
	// reset 신호가 비활성화된 후 픽셀이 입력되기 전까지 delay
	repeat(14800) @(posedge clk);
	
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

// count for line valid, 512x512로 변경시 고려해야함
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
		lcnt <= 10'd0;
	end
	else begin
		if(lcnt < 10'd739) begin
			lcnt <= lcnt + 10'd1;
		end
		else begin
			lcnt <= 10'd0;
		end
	end
end

// count for frame valid, 512x512로 변경시 고려해야함
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
		fcnt <= 19'd0;
	end
	else begin
		if(fcnt < 19'd369999) begin
			fcnt <= fcnt + 19'd1;
		end
		else begin
			fcnt <= 19'd0;
		end
	end
end

// line valid, 512x512로 변경시 고려해야함
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
		lval <= 1'b0;
	end
	else begin
		if(lcnt < 10'd99 || lcnt == 10'd739) begin
			lval <= 1'b0;
		end
		else begin
			lval <= 1'b1;
		end
	end
end

// frame valid, 512x512로 변경시 고려해야함
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
		fval <= 1'd0;
	end
	else begin
		if(fcnt < 19'd14799 || fcnt == 19'd369999) begin
			fval <= 1'd0;
		end
		else begin
			fval <= 1'd1;
		end
	end
end

// pixel data
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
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
always @(posedge clk or negedge nrst)
begin
	if(!nrst) begin
		col <= 10'd0;
	end
	else begin
		if(ofval && olval) begin			//512x512라는 특수성을 고려해 보다 쉽게 기술 가능. 고민해보기 
			if(col < 10'd639) begin	
				col <= col + 10'd1;
			end
			else begin
				col <= 10'd0;
			end
		end
		else begin
			col <= 10'd0;
		end
	end
end				

always @(posedge clk)
begin
	if(ofval && olval) begin				//512x512로 변경시 고려해야함
		if(col == 10'd639) begin
			$fwrite(outpgm, "%4d\n", avg);
		end
		else begin
			$fwrite(outpgm, "%4d", avg);
		end
	end
end

endmodule
