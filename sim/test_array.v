// Self-checking testbench: compares array.v with a reference DFT.
// X0,X2,X4,X6 must be exact. X1,X3,X5,X7 use the shift-add 0.707
// approximation (right_shift.v), so an error up to TOL is accepted.
module test_array;

    parameter TOL = 15;
    parameter N_RANDOM = 2000;

    reg clk, rst;
    reg signed [7:0] xr [0:7];
    reg signed [7:0] xi [0:7];
    wire signed [11:0] yr0,yr1,yr2,yr3,yr4,yr5,yr6,yr7;
    wire signed [11:0] yi0,yi1,yi2,yi3,yi4,yi5,yi6,yi7;

    array dut(yi0, yr0, yi4, yr4, yi1, yr1, yi5, yr5,
              yi2, yr2, yi6, yr6, yi3, yr3, yi7, yr7,
              xi[0], xr[0], xi[4], xr[4], xi[2], xr[2], xi[6], xr[6],
              xi[1], xr[1], xi[5], xr[5], xi[3], xr[3], xi[7], xr[7], clk, rst);

    integer n, k, v, errors, checks, seed;
    real pi, sr, si, w, er, ei, max_err;

    always #5 clk = ~clk;

    task check_bin(input integer bin, input signed [11:0] gr, input signed [11:0] gi);
        begin
            sr = 0; si = 0;
            for (n=0; n<8; n=n+1) begin
                w = 2.0*pi*n*bin/8.0;
                sr = sr + xr[n]*$cos(w) + xi[n]*$sin(w);
                si = si + xi[n]*$cos(w) - xr[n]*$sin(w);
            end
            er = gr - sr; if (er < 0) er = -er;
            ei = gi - si; if (ei < 0) ei = -ei;
            if (er > max_err) max_err = er;
            if (ei > max_err) max_err = ei;
            checks = checks + 1;
            // odd bins: TOL, even bins: exact (0.01 only covers real rounding)
            if (er > ((bin%2) ? TOL : 0.01) || ei > ((bin%2) ? TOL : 0.01)) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAIL vector %0d X%0d: got %0d %0dj, expected %.1f %.1fj", v, bin, gr, gi, sr, si);
            end
        end
    endtask

    task run_vector;
        begin
            repeat (4) @(negedge clk);   // 3 pipeline stages + margin
            check_bin(0,yr0,yi0); check_bin(1,yr1,yi1);
            check_bin(2,yr2,yi2); check_bin(3,yr3,yi3);
            check_bin(4,yr4,yi4); check_bin(5,yr5,yi5);
            check_bin(6,yr6,yi6); check_bin(7,yr7,yi7);
            v = v + 1;
        end
    endtask

    integer i, j;
    initial begin
        clk = 0; rst = 1; errors = 0; checks = 0; v = 0; seed = 1; max_err = 0;
        pi = 3.14159265358979;
        for (j=0; j<8; j=j+1) begin xr[j] = 0; xi[j] = 0; end
        repeat (3) @(negedge clk);
        rst = 0;

        // impulses at every position, real then imaginary
        for (i=0; i<16; i=i+1) begin
            for (j=0; j<8; j=j+1) begin
                xr[j] = (i == j)   ? 100 : 0;
                xi[j] = (i == j+8) ? 100 : 0;
            end
            run_vector;
        end

        // random full-range values
        for (i=0; i<N_RANDOM; i=i+1) begin
            for (j=0; j<8; j=j+1) begin xr[j] = $random(seed); xi[j] = $random(seed); end
            run_vector;
        end

        // worst case: every one of the 65536 combinations of -128 / +127
        for (i=0; i<65536; i=i+1) begin
            for (j=0; j<8; j=j+1) begin
                xr[j] = i[j]   ? 127 : -128;
                xi[j] = i[j+8] ? 127 : -128;
            end
            run_vector;
        end

        $display("%0d checks, %0d errors, max error %.2f", checks, errors, max_err);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        $finish;
    end

endmodule
