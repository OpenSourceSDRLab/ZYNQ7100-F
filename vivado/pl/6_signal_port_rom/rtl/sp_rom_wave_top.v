`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/10/25 22:52:04
// Design Name: 
// Module Name: sp_rom_wave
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


module sp_rom_wave_top(
    input i_clk 
);
wire w_rden;
reg  [9:0] r_addr =0;
wire [7:0] w_data;

vio_0 vio_0 (
  .clk       (i_clk ),               
  .probe_out0(w_rden) 
);

ila_0 ila_0 (
	.clk   (i_clk),
	.probe0(w_data) 
);

blk_mem_gen_0 blk_mem_gen_0 (
  .clka  (i_clk), 
  .ena   (w_rden), 
  .addra (r_addr), 
  .douta (w_data)  
);

always@(posedge i_clk)
begin
    if(r_addr == 1023)
        r_addr <= 0;
    else if(w_rden)
        r_addr <= r_addr + 1;
end
endmodule
