module register_12(clk, reset, d, q); 

input clk, reset;
input [11:0] d;
output reg [11:0]q; 
 
always @(posedge clk) 
begin
    if (reset)    q <=12'd0;   
    else          q <= d; 

end

endmodule