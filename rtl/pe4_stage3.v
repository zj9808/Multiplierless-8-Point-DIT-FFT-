module pe4_stage3(out0,out1,out2,out3,a,b,c,d,clk,rst);

    //W = (-1-j)*0.707,  A = a+jb,  C = c+jd
    //s = 0.707(c+d),  t = 0.707(d-c)
    //out0+j*out1 = A+W*C = (a+t)+j(b-s)
    //out2+j*out3 = A-W*C = (a-t)+j(b+s)
    //x-y is computed as x+(~y)+1, the +1 goes into cin

    output [11:0] out0,out1,out2,out3;
    input clk, rst;
    input [9:0] a,b,c,d;

    wire [9:0] c_rs, d_rs; //0.707c, 0.707d
    right_shift r0(.out(c_rs), .in(c));
    right_shift r1(.out(d_rs), .in(d));

    //sign extension
    wire [10:0] temp_c_rs, temp_d_rs;
    wire [11:0] temp_a, temp_b, temp_s, temp_t;
    wire [10:0] s, t;

    assign temp_c_rs = {c_rs[9],c_rs};
    assign temp_d_rs = {d_rs[9],d_rs};
    assign temp_a = {{2{a[9]}},a};
    assign temp_b = {{2{b[9]}},b};
    assign temp_s = {s[10],s};
    assign temp_t = {t[10],t};

    wire [11:0] sum0, sum1, sum2, sum3;
    wire carry_mid_s, carry_mid_t, carry_mid_0, carry_mid_1, carry_mid_2, carry_mid_3;
    wire carry_s, carry_t, carry_0, carry_1, carry_2, carry_3;

    //s = 0.707d+0.707c
    cla_5 Clow_s(
        .cout(carry_mid_s),
        .S(s[4:0]),
        .cin(1'b0),
        .A(temp_d_rs[4:0]),
        .B(temp_c_rs[4:0])
    );
    cla_6 Chigh_s(
        .cout(carry_s),
        .S(s[10:5]),
        .cin(carry_mid_s),
        .A(temp_d_rs[10:5]),
        .B(temp_c_rs[10:5])
    );

    //t = 0.707d-0.707c
    cla_5 Clow_t(
        .cout(carry_mid_t),
        .S(t[4:0]),
        .cin(1'b1),
        .A(temp_d_rs[4:0]),
        .B(~temp_c_rs[4:0])
    );
    cla_6 Chigh_t(
        .cout(carry_t),
        .S(t[10:5]),
        .cin(carry_mid_t),
        .A(temp_d_rs[10:5]),
        .B(~temp_c_rs[10:5])
    );

    //a+t
    cla_6 Clow_0(
        .cout(carry_mid_0),
        .S(sum0[5:0]),
        .cin(1'b0),
        .A(temp_a[5:0]),
        .B(temp_t[5:0])
    );
    cla_6 Chigh_0(
        .cout(carry_0),
        .S(sum0[11:6]),
        .cin(carry_mid_0),
        .A(temp_a[11:6]),
        .B(temp_t[11:6])
    );

    //b-s
    cla_6 Clow_1(
        .cout(carry_mid_1),
        .S(sum1[5:0]),
        .cin(1'b1),
        .A(temp_b[5:0]),
        .B(~temp_s[5:0])
    );
    cla_6 Chigh_1(
        .cout(carry_1),
        .S(sum1[11:6]),
        .cin(carry_mid_1),
        .A(temp_b[11:6]),
        .B(~temp_s[11:6])
    );

    //a-t
    cla_6 Clow_2(
        .cout(carry_mid_2),
        .S(sum2[5:0]),
        .cin(1'b1),
        .A(temp_a[5:0]),
        .B(~temp_t[5:0])
    );
    cla_6 Chigh_2(
        .cout(carry_2),
        .S(sum2[11:6]),
        .cin(carry_mid_2),
        .A(temp_a[11:6]),
        .B(~temp_t[11:6])
    );

    //b+s
    cla_6 Clow_3(
        .cout(carry_mid_3),
        .S(sum3[5:0]),
        .cin(1'b0),
        .A(temp_b[5:0]),
        .B(temp_s[5:0])
    );
    cla_6 Chigh_3(
        .cout(carry_3),
        .S(sum3[11:6]),
        .cin(carry_mid_3),
        .A(temp_b[11:6]),
        .B(temp_s[11:6])
    );

    ff_12 f0(.out(out0), .clk(clk), .rst(rst), .in(sum0));  //1r
    ff_12 f1(.out(out1), .clk(clk), .rst(rst), .in(sum1));  //1i
    ff_12 f2(.out(out2), .clk(clk), .rst(rst), .in(sum2));  //2r
    ff_12 f3(.out(out3), .clk(clk), .rst(rst), .in(sum3));  //2i

endmodule
