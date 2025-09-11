module ButtonLEDs {
	input SW1,
	input SW2,
	input SW3,
	output LED1,
	output LED4
};

assign LED1 = SW3 ? SW1 & SW2 : SW1 + SW2;
assign LED4 = 1;

endmodule