module right_shift(out,in);
    
    output [9:0] out;
    input [9:0] in;
    
    wire [9:0] p1,p3,p4,p6,p7;
    wire [9:0] sum0 = p1+p3;
    wire [9:0] sum1 = p4+p6;

    assign p1 = {{1{in[9]}}, in[9:1]};
    assign p3 = {{3{in[9]}}, in[9:3]};
    assign p4 = {{4{in[9]}}, in[9:4]};
    assign p6 = {{6{in[9]}}, in[9:6]};
    assign p7 = {{7{in[9]}}, in[9:7]};

    assign out = sum0+sum1+p7;

endmodule
