`timescale 1ns / 1ns
module sim_pll();
reg clk;
initial clk = 0;
always#10 clk = ~clk;
wire w_clk_100M ;
wire w_clk_200M ;
wire w_clk_300M ;
wire w_clk_25M  ;
wire w_locked   ;
clk_wiz_0 clk_wiz_0
(
 .clk_out1 (w_clk_100M),     
 .clk_out2 (w_clk_200M),     
 .clk_out3 (w_clk_300M),     
 .clk_out4 (w_clk_25M ),     
 .locked   (w_locked  ),       
 .clk_in1  (clk       )      
);
endmodule