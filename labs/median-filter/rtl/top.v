`timescale 1ns / 1ps

module top(
					input			clk,
					input			rst,
					input			fval,
					input			lval,
					input 	[7:0]	Y,

					output  [7:0]	MED,
					output	reg 	olval,
					output  reg    	ofval
		);

                    wire   [8:0]    y_addr;
                    wire   [1:0]    y_wren;
                    
                    wire            lval_or;
                    
                    wire   [7:0]    q1;
                    wire   [7:0]    q2;
                    
                    wire    [7:0]       Sort_in_1;
                    wire    [7:0]       Sort_in_2;
                    wire    [7:0]       Sort_in_3;
                    wire    [7:0]       Sort_in_4;
                    wire    [7:0]       Sort_in_5;
                    wire    [7:0]       Sort_in_6;
                    wire    [7:0]       Sort_in_7;
                    wire    [7:0]       Sort_in_8;
                    wire    [7:0]       Sort_in_9;

                    wire    [7:0]       q1muxout;
                    wire    [7:0]       q2muxout;
                    wire    [7:0]       y2muxout;

                    reg             lval1;
                    reg             lval2;
                    reg             lval3;
                    reg             lval4;
                    reg             lval5;
                    reg             lval6;
                    reg             lval7;
                    reg             lval8;
                    reg             lval9;
                    reg             lval10;
                    reg             lval11;
                    
                    
                    reg             fval1;
                    reg             fval2;
                    reg             fval3;
                    reg             fval4;
                    reg             fval5;
                    reg             fval6;
                    reg             fval7;
                    reg             fval8;
                    reg             fval9;
                    reg             fval10;
                    reg             fval11;
                    
                    reg     [7:0]   q1_d1;
                    reg     [7:0]   d1_d2;

                    reg     [7:0]   q2_d3;
                    reg     [7:0]   d3_d4;

                    reg     [7:0]   y2_d5;
                    reg     [7:0]   d5_d6;

                    reg     [7:0]   y1;
                    reg     [7:0]   y2;                    


BRAM            	RAM(
                            .clk    (   clk     ),
                            .rst    (   rst     ),
						    .fval   (   fval    ),
						    .lval   (   lval    ),
						    .Y      (     Y     ),

						    .q1     (    q1     ),	
							.q2     (    q2     )
					   );

SORTING_NETWORK	NET(
                            .clk(clk),
                            .rst(rst),
                            .in1(Sort_in_1),
                            .in2(Sort_in_2),
                            .in3(Sort_in_3),
                            .in4(Sort_in_4),
                            .in5(Sort_in_5),
                            .in6(Sort_in_6),
                            .in7(Sort_in_7),
                            .in8(Sort_in_8),
                            .in9(Sort_in_9),
                            
                            .median(MED)
                    );
					
///////////////////////// mux comb logic/////////////////////////////////

assign lval_or = (lval2)|(lval3);


assign q1muxout = (lval2)   ?   q1  :   8'b0;
assign q2muxout = (lval2)   ?   q2  :   8'b0; 
assign y2muxout = (lval2)   ?   y2  :   8'b0;


assign Sort_in_1 = (lval_or)    ?   q1muxout    :   8'b0;
assign Sort_in_2 = (lval_or)    ?   q1_d1       :   8'b0; 
assign Sort_in_3 = (lval_or)    ?   d1_d2       :   8'b0;
assign Sort_in_4 = (lval_or)    ?   q2muxout    :   8'b0;
assign Sort_in_5 = (lval_or)    ?   q2_d3       :   8'b0;
assign Sort_in_6 = (lval_or)    ?   d3_d4       :   8'b0;
assign Sort_in_7 = (lval_or)    ?   y2muxout    :   8'b0;
assign Sort_in_8 = (lval_or)    ?   y2_d5       :   8'b0;
assign Sort_in_9 = (lval_or)    ?   d5_d6       :   8'b0;

/////////////////////////////lval seq logic////////////////////////
always@(posedge clk or negedge rst)begin
    if(!rst)
        lval1   <=  1'b0;
    else begin
        lval1   <=  lval;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval2   <=  1'b0;
    else begin
        lval2   <=  lval1;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval3   <=  1'b0;
    else begin
        lval3   <=  lval2;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval4   <=  1'b0;
    else begin
        lval4   <=  lval3;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval5   <=  1'b0;
    else begin
        lval5   <=  lval4;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval6   <=  1'b0;
    else begin
        lval6   <=  lval5;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval7   <=  1'b0;
    else begin
        lval7   <=  lval6;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval8   <=  1'b0;
    else begin
        lval8   <=  lval7;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval9   <=  1'b0;
    else begin
        lval9   <=  lval8;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval10   <=  1'b0;
    else begin
        lval10  <=  lval9;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval11   <=  1'b0;
    else begin
        lval11  <=  lval10;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        olval   <=  1'b0;
    else begin
        olval   <=  lval11;
    end
end
//////////////////////fval seq logic/////////////////////////////        
        
always@(posedge clk or negedge rst)begin
    if(!rst)
        fval1   <=  1'b0;
    else begin
        fval1   <=  fval;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval2   <=  1'b0;
    else begin
        fval2   <=  fval1;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval3   <=  1'b0;
    else begin
        fval3   <=  fval2;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval4   <=  1'b0;
    else begin
        fval4   <=  fval3;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval5   <=  1'b0;
    else begin
        fval5   <=  fval4;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval6   <=  1'b0;
    else begin
        fval6   <=  fval5;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval7   <=  1'b0;
    else begin
        fval7   <=  fval6;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval8   <=  1'b0;
    else begin
        fval8   <=  fval7;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval9   <=  1'b0;
    else begin
        fval9   <=  fval8;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval10   <=  1'b0;
    else begin
        fval10  <=  fval9;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval11   <=  1'b0;
    else begin
        fval11  <=  fval10;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        ofval   <=  1'b0;
    else begin
        ofval   <=  fval11;
    end
end
////////////////////pixel data seq logic///////////////////////




//////////////////////////////q1////////////////////////////////

always@(posedge clk or negedge rst)begin
    if(!rst)
        q1_d1  <=  8'b0;
    else begin
            q1_d1  <=  q1muxout;
    end         
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        d1_d2  <=  8'b0;
    else begin
        d1_d2   <=  q1_d1;
    end         
end
///////////////////////////////q2/////////////////////////////////

always@(posedge clk or negedge rst)begin
    if(!rst)
        q2_d3  <=  8'b0;
    else begin
        q2_d3  <=  q2muxout;
    end         
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        d3_d4  <=  8'b0;
    else begin
        d3_d4   <=  q2_d3;
    end         
end

/////////////////////////////Y///////////////////////////////

always@(posedge clk or negedge rst)begin
    if(!rst)
        y1  <=  8'b0;
    else begin
        y1  <=  Y;
    end
end


always@(posedge clk or negedge rst)begin
    if(!rst)
        y2  <=  8'b0;
    else begin
        y2  <= y1;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        y2_d5  <=  8'b0;
    else begin
        y2_d5  <=  y2muxout;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        d5_d6  <=  8'b0;
    else begin
        d5_d6   <=  y2_d5;
    end         
end

endmodule
