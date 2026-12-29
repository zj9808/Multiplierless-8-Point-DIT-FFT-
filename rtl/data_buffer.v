module data_buffer(clk, reset, data_xr0, data_xi0, data_xr1, data_xi1, data_xr2, data_xi2, data_xr3, data_xi3, data_xr4, data_xi4, data_xr5, data_xi5, data_xr6, data_xi6, data_xr7, data_xi7);
	input clk;
	input reset;
	output reg [7:0] data_xr0;
	output reg [7:0] data_xi0;
	output reg [7:0] data_xr1;
	output reg [7:0] data_xi1;
	output reg [7:0] data_xr2;
	output reg [7:0] data_xi2;
	output reg [7:0] data_xr3;
	output reg [7:0] data_xi3;
	output reg [7:0] data_xr4;
	output reg [7:0] data_xi4;
	output reg [7:0] data_xr5;
	output reg [7:0] data_xi5;
	output reg [7:0] data_xr6;
	output reg [7:0] data_xi6;
	output reg [7:0] data_xr7;
	output reg [7:0] data_xi7;

	always@(posedge clk) begin
		if(reset) begin
			data_xr0<=8'd0;
			data_xi0<=8'd0;
			data_xr1<=8'd0;
			data_xi1<=8'd0;
			data_xr2<=8'd0;
			data_xi2<=8'd0;
			data_xr3<=8'd0;
			data_xi3<=8'd0;
			data_xr4<=8'd0;
			data_xi4<=8'd0;
			data_xr5<=8'd0;
			data_xi5<=8'd0;
			data_xr6<=8'd0;
			data_xi6<=8'd0;
			data_xr7<=8'd0;
			data_xi7<=8'd0;
		end
		else begin
			data_xr0<=8'd00;
			data_xi0<=8'd01;
			data_xr1<=8'd00;
			data_xi1<=8'd01;
			data_xr2<=8'd00;
			data_xi2<=8'd01;
			data_xr3<=8'd00;
			data_xi3<=8'd01;
			data_xr4<=8'd00;
			data_xi4<=8'd01;
			data_xr5<=8'd00;
			data_xi5<=8'd01;
			data_xr6<=8'd00;
			data_xi6<=8'd01;
			data_xr7<=8'd00;
			data_xi7<=8'd01;
		end
	end


endmodule