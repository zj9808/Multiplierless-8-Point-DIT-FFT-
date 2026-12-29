module ff_stage1(out,clk,rst,in);
    
    output reg [8:0] out;
    input [8:0] in; 
    input clk, rst;

    always @(posedge clk)
        if(rst) out <= 9'b000000000;
        else out <= in;

endmodule
