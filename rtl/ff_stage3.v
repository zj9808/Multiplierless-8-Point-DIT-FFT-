module ff_stage3(out,clk,rst,in);
    
    output reg [10:0] out;
    input [10:0] in; 
    input clk, rst;

    always @(posedge clk)
        if(rst) out <= 11'b00000000000;
        else out <= in;

endmodule
