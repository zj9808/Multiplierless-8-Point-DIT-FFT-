module register_1 (clk, reset, d, q); 

input clk, reset;
input  d;
output reg q; 
 
always @(posedge clk) 
begin
    if (reset)    q <=0;   
    else          q <= d; 

end

endmodule