
`timescale 1ns / 1ps
module top(
            input clk,
            input rst,
            input fval,
            input lval,
            input [7:0] Y,
            
            output reg      [7:0] avg,
            output reg            olval,
            output reg            ofval
            );
            
            reg [8:0] y_addr;
            reg [3:0] y_wren;
			reg [12:0] Sum1;
			
			reg [10:0] Vsum1;
			reg [10:0] Vsum2;
			reg [10:0] Vsum3;
			reg [10:0] Vsum4;
			reg [10:0] Vsum5;

			reg 	   lval1;
			reg 	   lval2;
			reg 	   lval3;			
			reg 	   lval4;			
			reg 	   lval5;

			reg		   fval1;
			reg		   fval2;
			reg		   fval3;
			reg  	   fval4;
			reg		   fval5;

            
            reg   [7:0]      y1;
            reg   [7:0]      y2;
            
            wire             Ored_or;
            wire  [10:0]     Vsum_muxout;
            wire  [10:0]     Vsum;
            wire  [7:0]      q1;
            wire  [7:0]      q2;
            wire  [7:0]      q3;
            wire  [7:0]      q4;
            


assign Ored_or = lval2 | lval4;
assign Vsum_muxout = (lval2) ? Vsum : 11'd0 ;
assign Vsum = q1 + q2 + q3 + q4 + y2 ;

BRAM1RW512x8  BRAM1(
                    .clka(clk),
                    .wea(y_wren[0]),
                    .addra(y_addr),
                    .dina(Y),
                    .douta(q1)
                    );
                    
BRAM1RW512x8  BRAM2(
                    .clka(clk),
                    .wea(y_wren[1]),
                    .addra(y_addr),
                    .dina(Y),
                    .douta(q2)
                    );
                    
BRAM1RW512x8  BRAM3(
                    .clka(clk),
                    .wea(y_wren[2]),
                    .addra(y_addr),
                    .dina(Y),
                    .douta(q3)
                    );
                    
BRAM1RW512x8  BRAM4(
                    .clka(clk),
                    .wea(y_wren[3]),
                    .addra(y_addr),
                    .dina(Y),
                    .douta(q4)
                    );
                    
always@(posedge clk or negedge rst)begin
    if(!rst)
        y1 <= 8'b0;
    else begin
        y1 <= Y;
    end
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        y2 <= 8'b0;
    else begin
        y2 <= y1;
    end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        y_addr <= 9'b0;
    else begin
        if((y_addr<9'd511)&&lval==1'b1)
            y_addr <= y_addr + 9'd1;
        else
            y_addr <= 9'b0;
    end
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        y_wren <= 4'd1;
    else begin
        if(fval)
            if(y_addr==9'd511)
                y_wren <= {y_wren[2:0], y_wren[3]};
            else
                y_wren <= y_wren;
        else
            y_wren <= 4'd1;
    end         
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        Sum1 <= 13'b0;
    else begin
        if(Ored_or)
			Sum1 <= Sum1 + Vsum_muxout - Vsum5;
        else
            Sum1 <= 13'd0;
    end         
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        avg <= 8'b0;
    else 
		avg <= (Sum1 >> 5) + (Sum1 >> 7) + (Sum1 >> 10) ;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        Vsum1 <= 11'b0;
    else begin
		if(lval2)
			Vsum1 <= Vsum_muxout;
		else
			Vsum1 <= 11'b0;
	end
end

always@(posedge clk or negedge rst)begin
    if(!rst)
        Vsum2 <= 11'b0;
    else 
		Vsum2 <= Vsum1;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        Vsum3 <= 11'b0;
    else 
		Vsum3 <= Vsum2;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        Vsum4 <= 11'b0;
    else 
		Vsum4 <= Vsum3;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        Vsum5 <= 11'b0;
    else 
		Vsum5 <= Vsum4;
end 

////////////////////////////////////////////////////////////////

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval1 <= 11'b0;
    else 
		lval1 <= lval;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval2 <= 11'b0;
    else 
		lval2 <= lval1;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval3 <= 11'b0;
    else 
		lval3 <= lval2;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval4 <= 11'b0;
    else 
		lval4 <= lval3;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        lval5 <= 11'b0;
    else 
		lval5 <= lval4;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        olval <= 11'b0;
    else 
		olval <= lval5;
end 

///////////////////////////////////////////////////////////


always@(posedge clk or negedge rst)begin
    if(!rst)
        fval1 <= 11'b0;
    else 
		fval1 <= fval;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval2 <= 11'b0;
    else 
		fval2 <= fval1;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval3 <= 11'b0;
    else 
		fval3 <= fval2;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval4 <= 11'b0;
    else 
		fval4 <= fval3;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        fval5 <= 11'b0;
    else 
		fval5 <= fval4;
end 

always@(posedge clk or negedge rst)begin
    if(!rst)
        ofval <= 11'b0;
    else 
		ofval <= fval5;
end 
endmodule
