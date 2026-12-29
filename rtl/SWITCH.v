module SWITCH(  reset, bit_select, clk, switch);
	output reg reset;
	output reg [1:0] bit_select;
	input clk;
	input [1:0]switch;

	always@(posedge clk) begin
		if(switch==2'b11) begin
			reset<=1;
			bit_select<=2'b00;
		end
		else begin
			reset<=0;
			bit_select<=switch;
		end
	end

endmodule