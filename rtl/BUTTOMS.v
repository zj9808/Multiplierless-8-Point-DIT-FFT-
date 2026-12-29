module BUTTOMS(address, clk, reset, buttom1, buttom2, buttom3);

	output [3:0] address;
	input clk, reset, buttom1, buttom2, buttom3;

	reg [3:0] temp_address;


	reg temp1;
	reg counter1;

	reg temp2;
	reg counter2;

	reg temp3;
	reg counter3;

	register_4 r0(clk, reset, temp_address, address); 

	always@(posedge clk) begin
		if(reset) begin
			temp_address<=3'd0;
			temp1<=0;
			temp2<=0;
			temp3<=0;
			counter1<=0;
			counter2<=0;
			counter3<=0;
		end
		else begin
			if(temp1!=buttom1)begin
				if(counter1==0)begin
					counter1<=1;
					temp1<=buttom1;
				end
				else begin
					counter1<=0;
					temp1<=buttom1;
					if(temp_address==4'd15)begin
						temp_address<=4'd0;
					end
					else begin
						temp_address<=temp_address+1;
					end
				end
			end
			else if(temp2!=buttom2)begin
				if(counter2==0)begin
					counter2<=1;
					temp2<=buttom2;
				end
				else begin
					counter2<=0;
					temp2<=buttom2;
					if(temp_address==4'd0)begin
						temp_address<=4'd8;
					end
					else begin
						temp_address<=temp_address-1;
					end
				end
			end
			else if(temp3!=buttom3)begin
				if(counter3==0)begin
					counter3<=1;
					temp3<=buttom3;
				end
				else begin
					counter3<=0;
					temp3<=buttom3;
					temp_address<=4'd0;
				end
			end
			else begin
				temp_address<=temp_address;
			end
		end
	end









endmodule