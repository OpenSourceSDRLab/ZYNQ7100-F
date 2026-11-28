module sim_led_run();
reg clk ;
wire [3:0] led;
initial clk = 0;
always#10 clk = ~clk;
led_run led_run_inst(
    .i_clk (clk) ,
    .o_led (led)
);

endmodule