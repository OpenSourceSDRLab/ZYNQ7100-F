`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/26 00:42:05
// Design Name: 
// Module Name: sim_sp_rom_wave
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


module sim_sp_rom_wave();
reg clk , rden;
wire [7:0]w_data;
initial begin
    clk = 0;
    rden = 0;
    #2000;
    rden = 1;
    #20000;
    rden = 0;
    #20000;
    rden = 1;
end
always #5 clk = ~clk;
sp_rom_wave_top sp_rom_wave_inst(
    .i_clk  (clk ),
    .i_rden (rden),
    .o_data (w_data)
);
endmodule
