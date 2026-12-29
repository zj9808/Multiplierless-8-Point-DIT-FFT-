module register_4 (clk, reset, d, q); 

input clk, reset;
input [3:0] d;
output reg [3:0]q; 
 
always @(posedge clk) 
begin
    if (reset)    q <=4'd0;   
    else          q <= d; 

end

endmodule