module pe2_stage2(out0,out1,out2,out3,a,b,c,d,clk,rst);

    //W = -j,  A = a+jb,  C = c+jd
    //out0+j*out1 = A+W*C = (a+d)+j(b-c)
    //out2+j*out3 = A-W*C = (a-d)+j(b+c)
    output [9:0] out0,out1,out2,out3;
    input clk, rst;
    input [8:0] a,b,c,d;

    wire [31:0] d_neg_32, c_neg_32;
    wire [31:0] d_32, c_32;
    wire [9:0] d_neg, c_neg;

    wire [9:0] cla_out0, cla_out1, cla_out2, cla_out3;

    wire [4:0] sum_low_0;
    wire [4:0] sum_high_0;
    wire carry_mid_0;
    wire carry0;

    wire [4:0] sum_low_1;
    wire [4:0] sum_high_1;
    wire carry_mid_1;
    wire carry1;

    wire [4:0] sum_low_2;
    wire [4:0] sum_high_2;
    wire carry_mid_2;
    wire carry2;

    wire [4:0] sum_low_3;
    wire [4:0] sum_high_3;
    wire carry_mid_3;
    wire carry3;

    wire [9:0]temp_a;
    wire [9:0]temp_b;
    wire [9:0]temp_c;
    wire [9:0]temp_d;

    assign temp_a={a[8],a};
    assign temp_b={b[8],b};
    assign temp_c={c[8],c};
    assign temp_d={d[8],d};
 
    //a+d
    cla_5 Clow0(
        .cout(carry_mid_0),
        .S(sum_low_0),
        .cin(1'b0),
        .A(temp_a[4:0]),
        .B(temp_d[4:0])
    );
    cla_5 Chigh0(
        .cout(carry0),
        .S(sum_high_0),
        .cin(carry_mid_0),
        .A(temp_a[9:5]),
        .B(temp_d[9:5])
    );



    //b-c
    assign c_32 = {{22{temp_c[9]}}, temp_c};
    assign c_neg_32 = ~c_32+1;
    assign c_neg = c_neg_32[9:0];

    cla_5 Clow1(
        .cout(carry_mid_1),
        .S(sum_low_1),
        .cin(1'b0),
        .A(temp_b[4:0]),
        .B(c_neg[4:0])
    );
    cla_5 Chigh1(
        .cout(carry1),
        .S(sum_high_1),
        .cin(carry_mid_1),
        .A(temp_b[9:5]),
        .B(c_neg[9:5])
    );

    //a-d
    assign d_32 = {{22{temp_d[8]}}, temp_d};
    assign d_neg_32 = ~d_32+1;
    assign d_neg = d_neg_32[9:0];

    cla_5 Clow2(
       .cout(carry_mid_2),
       .S(sum_low_2),
       .cin(1'b0),
       .A(temp_a[4:0]),
       .B(d_neg[4:0])
    );
    cla_5 Chigh2(
        .cout(carry2),
        .S(sum_high_2),
        .cin(carry_mid_2),
        .A(temp_a[9:5]),
        .B(d_neg[9:5])
    );


    //b+c
    cla_5 Clow3(
        .cout(carry_mid_3),
        .S(sum_low_3),
        .cin(1'b0),
        .A(temp_b[4:0]),
        .B(temp_c[4:0])
    );
    cla_5 Chigh3(
        .cout(carry3),
        .S(sum_high_3),
        .cin(carry_mid_3),
        .A(temp_b[9:5]),
        .B(temp_c[9:5])
    );

    assign cla_out0 = {sum_high_0,sum_low_0}; //a+d
    assign cla_out1 = {sum_high_1,sum_low_1}; //b-c
    assign cla_out2 = {sum_high_2,sum_low_2}; //a-d
    assign cla_out3 = {sum_high_3,sum_low_3}; //b+c


    ff_stage2 f0(.out(out0), .clk(clk), .rst(rst), .in(cla_out0));//a+d     //1r
    ff_stage2 f1(.out(out1), .clk(clk), .rst(rst), .in(cla_out1));//b-c     //1i
    ff_stage2 f2(.out(out2), .clk(clk), .rst(rst), .in(cla_out2));//a-d     //2r
    ff_stage2 f3(.out(out3), .clk(clk), .rst(rst), .in(cla_out3));//b+c     //2i

endmodule
