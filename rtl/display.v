module display(clk, reset, state, LED_position, xi0, xi1, xi2, xi3, xi4, xi5, xi6, xi7, xr0, xr1, xr2, xr3, xr4, xr5, xr6, xr7, bit_select, LED_display);
	
	input clk, reset;
	input [3:0] LED_position;
	input state;
	input [11:0]xi0;
	input [11:0]xi1;
	input [11:0]xi2;
	input [11:0]xi3;
	input [11:0]xi4;
	input [11:0]xi5;
	input [11:0]xi6;
	input [11:0]xi7;
	input [11:0]xr0;
	input [11:0]xr1;
	input [11:0]xr2;
	input [11:0]xr3;
	input [11:0]xr4;
	input [11:0]xr5;
	input [11:0]xr6;
	input [11:0]xr7;
	input [1:0]bit_select;
	output reg [3:0]LED_display;

	reg [11:0] ans_temp;

	always@(posedge clk)begin
		if(reset) begin
			LED_display<=4'd0;
			ans_temp<=12'd0;
		end
		else begin
			case(state)
				1'b1:begin
					case(LED_position)
						4'b0000:begin  //xr0
							ans_temp<=xr0;
						end
						4'b0001:begin  //xi0
							ans_temp<=xi0;
						end
						4'b0010:begin  //xr1
							ans_temp<=xr1;
						end
						4'b0011:begin  //xi1
							ans_temp<=xi1;
						end
						4'b0100:begin  //xr2
							ans_temp<=xr2;
						end
						4'b0101:begin  //xi2
							ans_temp<=xi2;
						end
						4'b0110:begin  //xr3
							ans_temp<=xr3;
						end
						4'b0111:begin  //xi3
							ans_temp<=xi3;
						end
						4'b1000:begin  //xr4
							ans_temp<=xr4;
						end
						4'b1001:begin  //xi4
							ans_temp<=xi4;
						end
						4'b1010:begin  //xr5
							ans_temp<=xr5;
						end
						4'b1011:begin  //xi5
							ans_temp<=xi5;
						end
						4'b1100:begin  //xr6
							ans_temp<=xr6;
						end
						4'b1101:begin  //xi6
							ans_temp<=xi6;
						end
						4'b1110:begin  //xr7
							ans_temp<=xr7;
						end
						4'b1111:begin  //xi7
							ans_temp<=xi7;
						end
						default:begin
							ans_temp<=12'd0;
						end
					endcase
					case(bit_select)
						2'b00:begin
							LED_display<={ans_temp[3],ans_temp[2],ans_temp[1],ans_temp[0]};
						end
						2'b01:begin
							LED_display<={ans_temp[7],ans_temp[6],ans_temp[5],ans_temp[4]};
						end
						2'b10:begin
							LED_display<={ans_temp[11],ans_temp[10],ans_temp[9],ans_temp[8]};
						end
						default:begin
							LED_display<=4'b0000;
						end
					endcase
				end
				1'b0:begin
					LED_display<=LED_position;
				end
			endcase
		end
	end
endmodule