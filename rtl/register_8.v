module register_8 (clk, reset, d, q); 

input clk, reset;
input [7:0] d;
output reg [7:0]q; 
 
always @(posedge clk) 
begin
    if (reset)    q <= 8'd0;   
    else          q <= d; 

end

endmodule