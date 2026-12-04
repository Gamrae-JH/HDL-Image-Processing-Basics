
module  SORTING_NETWORK(
                            input                   clk,
                            input                   rst,
                            input       [7:0]       in1,
                            input       [7:0]       in2,
                            input       [7:0]       in3,
                            input       [7:0]       in4,
                            input       [7:0]       in5,
                            input       [7:0]       in6,
                            input       [7:0]       in7,
                            input       [7:0]       in8,
                            input       [7:0]       in9,
                            
                            output      [7:0]       median
                         );

wire    [7:0]       min1,min2,min3,min4,
                    max1,max2,max3,max4;
                        
wire    [7:0]       min5,min6,min7,min8,
                    max5,max6,max7,max8;
                    
wire    [7:0]       min9,min10,min11,min12,
                    max9,max10,max11,max12;
                    
wire    [7:0]       min13,min14,min15,min16,
                    max13,max14,max15,max16;
                    
wire    [7:0]       min17,min18,min19,min20,
                    max17,max18,max19,max20;
                    
wire    [7:0]       min21,min22,min23,min24,
                    max21,max22,max23,max24;
                    
wire    [7:0]       min25,min26,min27,min28,
                    max25,max26,max27,max28;
                    
wire    [7:0]       min29,min30,min31,min32,
                    max29,max30,max31,max32;
                    
wire    [7:0]       min33,min34,min35,min36,
                    max33,max34,max35,max36;

SORTER  u1(
				.clk(clk),
				.rst(rst),
				.A(in1),
				.B(in2),

				.MIN(min1),
				.MAX(max1)
			);
			
SORTER  u2(
				.clk(clk),
				.rst(rst),
				.A(in3),
				.B(in4),

				.MIN(min2),
				.MAX(max2)
			);

SORTER  u3(
				.clk(clk),
				.rst(rst),
				.A(in5),
				.B(in6),

				.MIN(min3),
				.MAX(max3)
			);

SORTER  u4(
				.clk(clk),
				.rst(rst),
				.A(in7),
				.B(in8),

				.MIN(min4),
				.MAX(max4)
			);
			
SORTER  u5(
				.clk(clk),
				.rst(rst),
				.A(max1),
				.B(min2),

				.MIN(min5),
				.MAX(max5)
			);


SORTER  u6(
				.clk(clk),
				.rst(rst),
				.A(max2),
				.B(min3),

				.MIN(min6),
				.MAX(max6)
			);

SORTER  u7(
				.clk(clk),
				.rst(rst),
				.A(max3),
				.B(min4),

				.MIN(min7),
				.MAX(max7)
			);

SORTER  u8(
				.clk(clk),
				.rst(rst),
				.A(max4),
				.B(in9),

				.MIN(min8),
				.MAX(max8)
			);
			
SORTER  u9(
				.clk(clk),
				.rst(rst),
				.A(min1),
				.B(min5),

				.MIN(min9),
				.MAX(max9)
			);

SORTER  u10(
				.clk(clk),
				.rst(rst),
				.A(max5),
				.B(min6),

				.MIN(min10),
				.MAX(max10)
			);

SORTER  u11(
				.clk(clk),
				.rst(rst),
				.A(max6),
				.B(min7),

				.MIN(min11),
				.MAX(max11)
			);

SORTER  u12(
				.clk(clk),
				.rst(rst),
				.A(max7),
				.B(min8),

				.MIN(min12),
				.MAX(max12)
			);

SORTER  u13(
				.clk(clk),
				.rst(rst),
				.A(max9),
				.B(min10),

				.MIN(min13),
				.MAX(max13)
			);
SORTER  u14(
				.clk(clk),
				.rst(rst),
				.A(max10),
				.B(min11),

				.MIN(min14),
				.MAX(max14)
			);
			
SORTER  u15(
				.clk(clk),
				.rst(rst),
				.A(max11),
				.B(min12),

				.MIN(min15),
				.MAX(max15)
			);			
			
SORTER  u16(
				.clk(clk),
				.rst(rst),
				.A(max12),
				.B(max8),

				.MIN(min16),
				.MAX(max16)
			);			
			
SORTER  u17(
				.clk(clk),
				.rst(rst),
				.A(min9),
				.B(min13),

				.MIN(min17),
				.MAX(max17)
			);			
			
SORTER  u18(
				.clk(clk),
				.rst(rst),
				.A(max13),
				.B(min14),

				.MIN(min18),
				.MAX(max18)
			);			
			
SORTER  u19(
				.clk(clk),
				.rst(rst),
				.A(max14),
				.B(min15),

				.MIN(min19),
				.MAX(max19)
			);			
			
SORTER  u20(
				.clk(clk),
				.rst(rst),
				.A(max15),
				.B(min16),

				.MIN(min20),
				.MAX(max20)
			);			
			
SORTER  u21(
				.clk(clk),
				.rst(rst),
				.A(max17),
				.B(min18),

				.MIN(min21),
				.MAX(max21)
			);			
			
SORTER  u22(
				.clk(clk),
				.rst(rst),
				.A(max18),
				.B(min19),

				.MIN(min22),
				.MAX(max22)
			);			
			
SORTER  u23(
				.clk(clk),
				.rst(rst),
				.A(max19),
				.B(min20),

				.MIN(min23),
				.MAX(max23)
			);			
			
SORTER  u24(
				.clk(clk),
				.rst(rst),
				.A(max20),
				.B(max16),

				.MIN(min24),
				.MAX(max24)
			);			
			
SORTER  u25(
				.clk(clk),
				.rst(rst),
				.A(min17),
				.B(min21),

				.MIN(min25),
				.MAX(max25)
			);

SORTER  u26(
				.clk(clk),
				.rst(rst),
				.A(max21),
				.B(min22),

				.MIN(min26),
				.MAX(max26)
			);
			

SORTER  u27(
				.clk(clk),
				.rst(rst),
				.A(max22),
				.B(min23),

				.MIN(min27),
				.MAX(max27)
			);		
			
SORTER  u28(
				.clk(clk),
				.rst(rst),
				.A(max23),
				.B(min24),

				.MIN(min28),
				.MAX(max28)
			);		
			
SORTER  u29(
				.clk(clk),
				.rst(rst),
				.A(max25),
				.B(min26),

				.MIN(min29),
				.MAX(max29)
			);

SORTER  u30(
				.clk(clk),
				.rst(rst),
				.A(max26),
				.B(min27),

				.MIN(min30),
				.MAX(max30)
			);

SORTER  u31(
				.clk(clk),
				.rst(rst),
				.A(max27),
				.B(min28),

				.MIN(min31),
				.MAX(max31)
			);

SORTER  u32(
				.clk(clk),
				.rst(rst),
				.A(max24),
				.B(max28),

				.MIN(min32),
				.MAX(max32)
			);

SORTER  u33(
				.clk(clk),
				.rst(rst),
				.A(min25),
				.B(min29),

				.MIN(min33),
				.MAX(max33)
			);

SORTER  u34(
				.clk(clk),
				.rst(rst),
				.A(max29),
				.B(min30),

				.MIN(min34),
				.MAX(max34)
			);

SORTER  u35(
				.clk(clk),
				.rst(rst),
				.A(max30),
				.B(min31),

				.MIN(median),
				.MAX(max35)
			);

SORTER  u36(
				.clk(clk),
				.rst(rst),
				.A(max31),
				.B(min32),

				.MIN(min36),
				.MAX(max36)
			);
			
endmodule
