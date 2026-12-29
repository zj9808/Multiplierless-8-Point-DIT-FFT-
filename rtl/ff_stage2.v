module ff_stage2(out,clk,rst,in);
    
    output reg [9:0] out;
    input [9:0] in; 
    input clk, rst;

    always @(posedge clk)
        if(rst) out <= 10'b0000000000;
        else out <= in;

endmodule
