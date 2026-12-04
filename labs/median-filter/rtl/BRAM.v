module	BRAM(
				input						clk,
				input						rst,
				input						fval,
				input						lval,
				input				[7:0]	Y,

				output				[7:0]	q1,	
				output				[7:0]	q2
			);


                reg                 [8:0]   y_addr;
                reg                 [1:0]   y_wren;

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
        y_wren <= 2'b01;
    else begin
        if(fval)
            if(y_addr==9'd511)
                y_wren <= {y_wren[0], y_wren[1]};
            else
                y_wren <= y_wren;
        else
            y_wren <= 2'b01;
    end         
end 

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
endmodule
