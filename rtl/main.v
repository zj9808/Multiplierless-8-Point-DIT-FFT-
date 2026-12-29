module main( LED_display, clk, switch, buttom0, buttom1, buttom2, buttom3);
	output [3:0] LED_display;
	input [1:0] switch;
	input clk, buttom0, buttom1, buttom2, buttom3;

	wire reset;
	wire state;
	wire [1:0] bit_select;
	wire [3:0] address;
	wire [3:0] display;




	wire [7:0] xi0, xr0, xi4, xr4;
    wire [7:0] xi2, xr2, xi6, xr6;
    wire [7:0] xi1, xr1, xi5, xr5;
    wire [7:0] xi3, xr3, xi7, xr7;

    wire [11:0] yi0, yr0, yi4, yr4;
    wire [11:0] yi1, yr1, yi5, yr5;
    wire [11:0] yi2, yr2, yi6, yr6;
    wire [11:0] yi3, yr3, yi7, yr7;

    wire [11:0] display_yi0, display_yr0, display_yi4, display_yr4;
    wire [11:0] display_yi1, display_yr1, display_yi5, display_yr5;
    wire [11:0] display_yi2, display_yr2, display_yi6, display_yr6;
    wire [11:0] display_yi3, display_yr3, display_yi7, display_yr7;

    wire [7:0] data_xr0;
	wire [7:0] data_xi0;
	wire [7:0] data_xr1;
	wire [7:0] data_xi1;
	wire [7:0] data_xr2;
	wire [7:0] data_xi2;
	wire [7:0] data_xr3;
	wire [7:0] data_xi3;
	wire [7:0] data_xr4;
	wire [7:0] data_xi4;
	wire [7:0] data_xr5;
	wire [7:0] data_xi5;
	wire [7:0] data_xr6;
	wire [7:0] data_xi6;
	wire [7:0] data_xr7;
	wire [7:0] data_xi7;


	//data buffer
	data_buffer buffer(clk, reset, data_xr0, data_xi0, data_xr1, data_xi1,
			data_xr2, data_xi2, data_xr3, data_xi3, data_xr4, data_xi4, data_xr5, 
			data_xi5, data_xr6, data_xi6, data_xr7, data_xi7);

	register_8 buffer_to_array_xi0(clk, reset, data_xi0, xi0); 
	register_8 buffer_to_array_xr0(clk, reset, data_xr0, xr0); 
	register_8 buffer_to_array_xi1(clk, reset, data_xi1, xi1); 
	register_8 buffer_to_array_xr1(clk, reset, data_xr1, xr1); 
	register_8 buffer_to_array_xi2(clk, reset, data_xi2, xi2); 
	register_8 buffer_to_array_xr2(clk, reset, data_xr2, xr2); 
	register_8 buffer_to_array_xi3(clk, reset, data_xi3, xi3); 
	register_8 buffer_to_array_xr3(clk, reset, data_xr3, xr3); 
	register_8 buffer_to_array_xi4(clk, reset, data_xi4, xi4); 
	register_8 buffer_to_array_xr4(clk, reset, data_xr4, xr4); 
	register_8 buffer_to_array_xi5(clk, reset, data_xi5, xi5); 
	register_8 buffer_to_array_xr5(clk, reset, data_xr5, xr5); 
	register_8 buffer_to_array_xi6(clk, reset, data_xi6, xi6); 
	register_8 buffer_to_array_xr6(clk, reset, data_xr6, xr6); 
	register_8 buffer_to_array_xi7(clk, reset, data_xi7, xi7); 
	register_8 buffer_to_array_xr7(clk, reset, data_xr7, xr7); 

	//Sophia array
	array sophia(yi0, yr0, yi4, yr4, yi1, yr1, yi5, yr5,
            yi2, yr2, yi6, yr6, yi3, yr3, yi7, yr7,
            xi0, xr0, xi4, xr4, xi2, xr2, xi6, xr6, 
            xi1, xr1, xi5, xr5, xi3, xr3, xi7, xr7, clk, reset);

	register_12 array_to_LED_yi0(clk, reset, yi0, display_yi0); 
	register_12 array_to_LED_yr0(clk, reset, yr0, display_yr0); 
	register_12 array_to_LED_yi1(clk, reset, yi1, display_yi1); 
	register_12 array_to_LED_yr1(clk, reset, yr1, display_yr1); 
	register_12 array_to_LED_yi2(clk, reset, yi2, display_yi2); 
	register_12 array_to_LED_yr2(clk, reset, yr2, display_yr2); 
	register_12 array_to_LED_yi3(clk, reset, yi3, display_yi3); 
	register_12 array_to_LED_yr3(clk, reset, yr3, display_yr3); 
	register_12 array_to_LED_yi4(clk, reset, yi4, display_yi4); 
	register_12 array_to_LED_yr4(clk, reset, yr4, display_yr4); 
	register_12 array_to_LED_yi5(clk, reset, yi5, display_yi5); 
	register_12 array_to_LED_yr5(clk, reset, yr5, display_yr5); 
	register_12 array_to_LED_yi6(clk, reset, yi6, display_yi6); 
	register_12 array_to_LED_yr6(clk, reset, yr6, display_yr6); 
	register_12 array_to_LED_yi7(clk, reset, yi7, display_yi7); 
	register_12 array_to_LED_yr7(clk, reset, yr7, display_yr7); 


	//display surface
	display out_to_led(clk, reset, state, address, 
			display_yi0, display_yi1, display_yi2, display_yi3, display_yi4, display_yi5, display_yi6, display_yi7, display_yr0, 
			display_yr1, display_yr2, display_yr3, display_yr4, display_yr5, display_yr6, display_yr7, bit_select, 
			display);

	register_4 last(clk, reset, display, LED_display); 
	
	//SWITCH (reset, bit-select)
	SWITCH two_bit_switch(  reset, bit_select, clk, switch);

	//buttom0 (state)
	STATE state_buttom0(state, clk, reset, buttom0);

	//buttom1 (address+1), buttom2 (address-1), buttom3 (address=0)
	BUTTOMS bottoms(address, clk, reset, buttom1, buttom2, buttom3);



endmodule