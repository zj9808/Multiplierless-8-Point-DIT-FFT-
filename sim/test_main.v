// Self-checking testbench for the whole system (main.v).
// It only uses the board pins: buttons and switches in, LEDs out.
//   switch  11 = reset, 00/01/10 = show bits [3:0]/[7:4]/[11:8]
//   buttom0 = toggle address/value display, buttom1 = address+1,
//   buttom2 = address-1, buttom3 = address 0 (all act on release)
// Buttons are ideal here: contact bounce is NOT simulated.
module test_main;

    parameter TOL = 15;       // allowed error of X1,X3,X5,X7 (0.707 approximation)
    parameter N_RANDOM = 20;

    reg clk;
    reg [1:0] switch;
    reg [3:0] btn;            // btn[0]=buttom0 ... btn[3]=buttom3
    wire [3:0] LED_display;

    main dut(LED_display, clk, switch, btn[0], btn[1], btn[2], btn[3]);

    always #5 clk = ~clk;

    reg signed [7:0] xr [0:7];
    reg signed [7:0] xi [0:7];
    reg signed [11:0] got, hw;
    integer checks, errors, seed, i, j, n;
    real pi, w, ref_v, err, max_err;

    task settle; repeat (15) @(negedge clk); endtask

    task check_led(input [3:0] expected, input [8*32-1:0] what);
        begin
            checks = checks + 1;
            if (LED_display !== expected) begin
                errors = errors + 1;
                $display("FAIL %0s: LED=%b, expected %b", what, LED_display, expected);
            end
        end
    endtask

    task press(input integer b);
        begin btn[b] = 1; settle; btn[b] = 0; settle; end
    endtask

    // replace the constants of data_buffer by xr[], xi[]
    // (force cannot read array elements in iverilog, so go through stim)
    reg [127:0] stim;
    task load_inputs;
        begin
            for (j=0; j<8; j=j+1) begin stim[8*j +: 8] = xr[j]; stim[64+8*j +: 8] = xi[j]; end
            force dut.data_xr0 = stim[7:0]; force dut.data_xi0 = stim[71:64];
            force dut.data_xr1 = stim[15:8]; force dut.data_xi1 = stim[79:72];
            force dut.data_xr2 = stim[23:16]; force dut.data_xi2 = stim[87:80];
            force dut.data_xr3 = stim[31:24]; force dut.data_xi3 = stim[95:88];
            force dut.data_xr4 = stim[39:32]; force dut.data_xi4 = stim[103:96];
            force dut.data_xr5 = stim[47:40]; force dut.data_xi5 = stim[111:104];
            force dut.data_xr6 = stim[55:48]; force dut.data_xi6 = stim[119:112];
            force dut.data_xr7 = stim[63:56]; force dut.data_xi7 = stim[127:120];
            settle;
        end
    endtask

    // FFT result inside the chip that belongs to an address
    task get_hw(input integer addr);
        case (addr)
            0: hw = dut.yr0;   1: hw = dut.yi0;   2: hw = dut.yr1;   3: hw = dut.yi1;
            4: hw = dut.yr2;   5: hw = dut.yi2;   6: hw = dut.yr3;   7: hw = dut.yi3;
            8: hw = dut.yr4;   9: hw = dut.yi4;  10: hw = dut.yr5;  11: hw = dut.yi5;
           12: hw = dut.yr6;  13: hw = dut.yi6;  14: hw = dut.yr7;  15: hw = dut.yi7;
        endcase
    endtask

    // read the 12-bit value of the current address through the LEDs
    task check_value(input integer addr);
        begin
            switch = 2'b00; settle; got[3:0]  = LED_display;
            switch = 2'b01; settle; got[7:4]  = LED_display;
            switch = 2'b10; settle; got[11:8] = LED_display;

            get_hw(addr);
            checks = checks + 1;
            if (got !== hw) begin
                errors = errors + 1;
                $display("FAIL display, address %0d: LED value %0d, FFT output %0d", addr, got, hw);
            end

            ref_v = 0;
            for (n=0; n<8; n=n+1) begin
                w = 2.0*pi*n*(addr/2)/8.0;
                if (addr%2 == 0) ref_v = ref_v + xr[n]*$cos(w) + xi[n]*$sin(w);
                else             ref_v = ref_v + xi[n]*$cos(w) - xr[n]*$sin(w);
            end
            err = got - ref_v; if (err < 0) err = -err;
            checks = checks + 1;
            // written as !(<=) so that an unknown (x) value also fails
            if ((^got === 1'bx) || !(err <= (((addr/2)%2) ? TOL : 0.01))) begin
                errors = errors + 1;
                $display("FAIL DFT, address %0d: LED value %0d, expected %.1f", addr, got, ref_v);
            end
            if (err > max_err) max_err = err;
        end
    endtask

    // walk through all 16 addresses; buttom1 wraps 15 -> 0 at the end
    task check_all_values;
        for (i=0; i<16; i=i+1) begin check_value(i); press(1); end
    endtask

    initial begin
        clk = 0; switch = 2'b11; btn = 0;
        checks = 0; errors = 0; seed = 1; max_err = 0; pi = 3.14159265358979;

        // ---- 1. reset, address display
        settle; check_led(0, "in reset");
        switch = 2'b00; settle; check_led(0, "after reset");

        // ---- 2. buttom1: +1 on release only, 15 -> 0
        btn[1] = 1; settle; check_led(0, "buttom1 held");
        btn[1] = 0; settle; check_led(1, "buttom1 released");
        for (i=2; i<=16; i=i+1) begin press(1); check_led(i%16, "buttom1 +1"); end

        // ---- 3. buttom2: -1 on release only
        for (i=0; i<15; i=i+1) press(1);
        check_led(15, "address 15");
        btn[2] = 1; settle; check_led(15, "buttom2 held");
        btn[2] = 0; settle; check_led(14, "buttom2 released");
        for (i=13; i>=0; i=i-1) begin press(2); check_led(i, "buttom2 -1"); end

        // ---- 4. buttom3: back to 0 on release only
        for (i=0; i<5; i=i+1) press(1);
        btn[3] = 1; settle; check_led(5, "buttom3 held");
        btn[3] = 0; settle; check_led(0, "buttom3 released");

        // ---- 5. the address display ignores the bit-select switches
        for (i=0; i<9; i=i+1) press(1);
        switch = 2'b01; settle; check_led(9, "address, switch 01");
        switch = 2'b10; settle; check_led(9, "address, switch 10");
        switch = 2'b00; press(3);

        // ---- 6. buttom0: value display, with the data stored in data_buffer
        xr[0] = dut.data_xr0; xi[0] = dut.data_xi0;
        xr[1] = dut.data_xr1; xi[1] = dut.data_xi1; xr[2] = dut.data_xr2; xi[2] = dut.data_xi2;
        xr[3] = dut.data_xr3; xi[3] = dut.data_xi3; xr[4] = dut.data_xr4; xi[4] = dut.data_xi4;
        xr[5] = dut.data_xr5; xi[5] = dut.data_xi5; xr[6] = dut.data_xr6; xi[6] = dut.data_xi6;
        xr[7] = dut.data_xr7; xi[7] = dut.data_xi7;
        press(0);
        check_all_values;

        // ---- 7. other inputs: impulse, extreme values, random
        for (j=0; j<8; j=j+1) begin xr[j] = (j==1) ? 100 : 0; xi[j] = 0; end
        load_inputs; check_all_values;
        for (j=0; j<8; j=j+1) begin xr[j] = -128; xi[j] = 127; end
        load_inputs; check_all_values;
        repeat (N_RANDOM) begin
            for (j=0; j<8; j=j+1) begin xr[j] = $random(seed); xi[j] = $random(seed); end
            load_inputs; check_all_values;
        end

        // ---- 8. buttom0 again: back to the address display
        switch = 2'b00; press(1); press(1); press(1);
        press(0); check_led(3, "back to address display");

        // ---- 9. reset clears both the address and the display mode
        press(0);
        switch = 2'b11; settle; check_led(0, "second reset");
        switch = 2'b00; settle; check_led(0, "address after second reset");
        press(1); check_led(1, "mode after second reset");

        // ---- 10. address 0 - 1: reported only, not counted as an error
        press(3); press(2);
        if (LED_display !== 4'd15)
            $display("NOTE: address 0 - 1 gives %0d, not 15 (see BUTTOMS.v)", LED_display);

        $display("%0d checks, %0d errors, max DFT error %.2f", checks, errors, max_err);
        if (errors == 0) $display("PASS"); else $display("FAIL");
        $finish;
    end

endmodule
