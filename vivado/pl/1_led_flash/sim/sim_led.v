`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/27 15:46:10
// Design Name: 
// Module Name: sim_led
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sim_led();
reg clk ;
wire [3:0] led;
initial clk = 0;
always#10 clk = ~clk;

LED LED_inst(
    .i_clk(clk),
    .o_led(led)
);
endmodule
