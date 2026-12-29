module array(yi0, yr0, yi4, yr4, yi1, yr1, yi5, yr5,
            yi2, yr2, yi6, yr6, yi3, yr3, yi7, yr7,
            xi0, xr0, xi4, xr4, xi2, xr2, xi6, xr6, 
            xi1, xr1, xi5, xr5, xi3, xr3, xi7, xr7, clk, rst);

    input [7:0] xi0, xr0, xi4, xr4;
    input [7:0] xi2, xr2, xi6, xr6;
    input [7:0] xi1, xr1, xi5, xr5;
    input [7:0] xi3, xr3, xi7, xr7;

    input clk, rst;

    output [11:0] yi0, yr0, yi4, yr4;
    output [11:0] yi1, yr1, yi5, yr5;
    output [11:0] yi2, yr2, yi6, yr6;
    output [11:0] yi3, yr3, yi7, yr7;

    wire [8:0] ai0, ar0, ai1, ar1;
    wire [8:0] ai2, ar2, ai3, ar3;
    wire [8:0] ai4, ar4, ai5, ar5;
    wire [8:0] ai6, ar6, ai7, ar7;

    wire [9:0] bi0, br0, bi1, br1;
    wire [9:0] bi2, br2, bi3, br3;
    wire [9:0] bi4, br4, bi5, br5;
    wire [9:0] bi6, br6, bi7, br7;

    //stage 1
    pe1_stage1 p0(ar0, ai0, ar1, ai1, xr0, xi0, xr4, xi4, clk, rst);
    pe1_stage1 p1(ar2, ai2, ar3, ai3, xr2, xi2, xr6, xi6, clk, rst);
    pe1_stage1 p2(ar4, ai4, ar5, ai5, xr1, xi1, xr5, xi5, clk, rst);
    pe1_stage1 p3(ar6, ai6, ar7, ai7, xr3, xi3, xr7, xi7, clk, rst);

    //stage 2
    pe1_stage2 p4(br0, bi0, br2, bi2, ar0, ai0, ar2, ai2, clk, rst);
    pe2_stage2 p5(br1, bi1, br3, bi3, ar1, ai1, ar3, ai3, clk, rst);
    pe1_stage2 p6(br4, bi4, br6, bi6, ar4, ai4, ar6, ai6, clk, rst);
    pe2_stage2 p7(br5, bi5, br7, bi7, ar5, ai5, ar7, ai7, clk, rst);

    //stage 3
    //p8, p9 results always fit in 11 bits, sign-extend them to 12 bits
    wire [10:0] y11r0, y11i0, y11r4, y11i4;
    wire [10:0] y11r2, y11i2, y11r6, y11i6;
    assign yr0 = {y11r0[10],y11r0};
    assign yi0 = {y11i0[10],y11i0};
    assign yr4 = {y11r4[10],y11r4};
    assign yi4 = {y11i4[10],y11i4};
    assign yr2 = {y11r2[10],y11r2};
    assign yi2 = {y11i2[10],y11i2};
    assign yr6 = {y11r6[10],y11r6};
    assign yi6 = {y11i6[10],y11i6};

    pe1_stage3 p8(y11r0, y11i0, y11r4, y11i4, br0, bi0, br4, bi4, clk, rst);
    pe2_stage3 p9(y11r2, y11i2, y11r6, y11i6, br2, bi2, br6, bi6, clk, rst);
    pe3_stage3 p10(yr1, yi1, yr5, yi5, br1, bi1, br5, bi5, clk, rst);
    pe4_stage3 p11(yr3, yi3, yr7, yi7, br3, bi3, br7, bi7, clk, rst);

endmodule
