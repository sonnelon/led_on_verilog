module led (
  input clk,
  output reg led_on
);

initial led_on = 1'b0;

always @ (posedge clk) begin
	led_on  <= ~led_on;
end

initial begin
	$dumpfile("led.vcd"); 
	$dumpvars(0, led);
end

endmodule
