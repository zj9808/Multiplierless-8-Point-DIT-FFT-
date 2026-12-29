module ff_12(out,clk,rst,in);
    
    output reg [11:0] out;
    input [11:0] in; 
    input clk, rst;

    always @(posedge clk)
        if(rst) out <= 12'b000000000000;
        else out <= in;

endmodule
