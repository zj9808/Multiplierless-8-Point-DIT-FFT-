module pe1_stage3(out0,out1,out2,out3,a,b,c,d,clk,rst);

    
    output [10:0] out0,out1,out2,out3;
    input clk, rst;
    input [9:0] a,b,c,d;

    wire [31:0] d_neg_32, c_neg_32;
    wire [31:0] d_32, c_32;
    wire [10:0] d_neg, c_neg;

    wire [10:0] cla_out0, cla_out1, cla_out2, cla_out3;

    wire [4:0] sum_low_0;
    wire [5:0] sum_high_0;
    wire carry_mid_0;
    wire carry0;

    wire [4:0] sum_low_1;
    wire [5:0] sum_high_1;
    wire carry_mid_1;
    wire carry1;

    wire [4:0] sum_low_2;
    wire [5:0] sum_high_2;
    wire carry_mid_2;
    wire carry2;

    wire [4:0] sum_low_3;
    wire [5:0] sum_high_3;
    wire carry_mid_3;
    wire carry3;

    wire [10:0]temp_a;
    wire [10:0]temp_b;
    wire [10:0]temp_c;
    wire [10:0]temp_d;

    assign temp_a={a[9],a};
    assign temp_b={b[9],b};
    assign temp_c={c[9],c};
    assign temp_d={d[9],d};

 
    //b+d
    cla_5 Clow0(
        .cout(carry_mid_0),
        .S(sum_low_0),
        .cin(1'b0),
        .A(temp_b[4:0]),
        .B(temp_d[4:0])
    );
    cla_6 Chigh0(
        .cout(carry0),
        .S(sum_high_0),
        .cin(carry_mid_0),
        .A(temp_b[10:5]),
        .B(temp_d[10:5])
    );

    //a+c
    cla_5 Clow1(
        .cout(carry_mid_1),
        .S(sum_low_1),
        .cin(1'b0),
        .A(temp_a[4:0]),
        .B(temp_c[4:0])
    );
    cla_6 Chigh1(
        .cout(carry1),
        .S(sum_high_1),
        .cin(carry_mid_1),
        .A(temp_a[10:5]),
        .B(temp_c[10:5])
    );

    //b-d
    assign d_32 = {{21{temp_d[10]}}, temp_d};
    assign d_neg_32 = ~d_32+1;
    assign d_neg = d_neg_32[10:0];

    cla_5 Clow2(
        .cout(carry_mid_2),
        .S(sum_low_2),
        .cin(1'b0),
        .A(temp_b[4:0]),
        .B(d_neg[4:0])
    );
    cla_6 Chigh2(
        .cout(carry2),
        .S(sum_high_2),
        .cin(carry_mid_2),
        .A(temp_b[10:5]),
        .B(d_neg[10:5])
    );

    //a-c
    assign c_32 = {{21{temp_c[10]}}, temp_c};
    assign c_neg_32 = ~c_32+1;
    assign c_neg = c_neg_32[10:0];

    cla_5 Clow3(
       .cout(carry_mid_3),
       .S(sum_low_3),
       .cin(1'b0),
       .A(temp_a[4:0]),
       .B(c_neg[4:0])
    );
    cla_6 Chigh3(
        .cout(carry3),
        .S(sum_high_3),
        .cin(carry_mid_3),
        .A(temp_a[10:5]),
        .B(c_neg[10:5])
    );


    assign cla_out0 = {sum_high_0,sum_low_0};  //b+d
    assign cla_out1 = {sum_high_1,sum_low_1};  //a+c
    assign cla_out2 = {sum_high_2,sum_low_2};  //b-d
    assign cla_out3 = {sum_high_3,sum_low_3};  //a-c


    ff_stage3 f0(.out(out0), .clk(clk), .rst(rst), .in(cla_out1));   //1r 
    ff_stage3 f1(.out(out1), .clk(clk), .rst(rst), .in(cla_out0));   //1i
    ff_stage3 f2(.out(out2), .clk(clk), .rst(rst), .in(cla_out3));   //2r
    ff_stage3 f3(.out(out3), .clk(clk), .rst(rst), .in(cla_out2));   //2i

endmodule
