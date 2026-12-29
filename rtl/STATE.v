module STATE(state, clk, reset, buttom0);
	output state;
	input clk, reset, buttom0;

	reg temp_state;
	reg temp;
	reg counter;

	register_1 reg_state(clk, reset, temp_state, state); 

	always@(posedge clk)begin
		if(reset)begin
			temp<=0;     //modified this
			counter<=0;
			temp_state<=0;
		end
		else begin
			if(temp!=buttom0)begin
				if(counter==0)begin
					counter<=1;
					temp<=buttom0;
				end
				else begin
					counter<=0;
					temp<=buttom0;
					temp_state<=!temp_state;
				end
			end
			else begin
				counter<=counter;
			end
		end
		
	end


endmodule