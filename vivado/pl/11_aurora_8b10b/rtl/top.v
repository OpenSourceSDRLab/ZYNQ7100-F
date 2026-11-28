`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/06 20:55:13
// Design Name: 
// Module Name: top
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


module top(
    input rxp,
    input rxn,
    output txp,
    output txn,
    input  gt_refclk_p,
    input  gt_refclk_n,
    input  clk_50Mhz ,
    output tx_disable

    );

wire init_clk;
wire user_clk;
wire gt_refclk;
wire hard_err   ;
wire soft_err   ;
wire channel_up ;
wire lane_up    ;
wire gt_reset   ;
wire reset      ;
wire [2:0]loopback   ;
wire power_down ;
wire drp_clk    ;
wire m_axis_tx_tready  ;
wire m_axis_tx_tvalid  ;
wire [15:0] m_axis_tx_tdata   ;
wire [15:0] s_axis_rx_tdata ;
wire        s_axis_rx_tvalid;
wire        locked;

assign          drp_clk   = clk_100Mhz    ;
assign          init_clk  = clk_100Mhz    ;

assign          tx_disable = 0;
IBUFDS_GTE2 #(
    .CLKCM_CFG("TRUE"),   // Refer to Transceiver User Guide
    .CLKRCV_TRST("TRUE"), // Refer to Transceiver User Guide
    .CLKSWING_CFG(2'b11)  // Refer to Transceiver User Guide
 )
 IBUFDS_GTE2_inst (
    .O    (gt_refclk),         // 1-bit output: Refer to Transceiver User Guide
    .ODIV2(), // 1-bit output: Refer to Transceiver User Guide
    .CEB  (0),     // 1-bit input: Refer to Transceiver User Guide
    .I    (gt_refclk_p),         // 1-bit input: Refer to Transceiver User Guide
    .IB   (gt_refclk_n)        // 1-bit input: Refer to Transceiver User Guide
 );
 clk_wiz_0 clk_wiz_0
 (

  .clk_out1(clk_100Mhz),   
  .locked(locked),       
  .clk_in1(clk_50Mhz)     
);
reset_ctrl reset_ctrl(
	.initclk    (init_clk  ),
	.fpga_rst_n (locked   ),
	.channelup  (channel_up),
	.laneup     (lane_up   ),
	.reset      (reset     ),
	.gt_reset   (gt_reset  )
);
aurora_module aurora_module(
    .hard_err        (hard_err   ),
    .soft_err        (soft_err   ),
    .channel_up      (channel_up ),
    .lane_up         (lane_up    ),
    .txp             (txp        ),
    .txn             (txn        ),
    .rxp             (rxp        ),
    .rxn             (rxn        ),
    .reset           (reset      ),
    .gt_reset        (gt_reset   ),
    .loopback        (0   ),
    .power_down      (power_down ),
    .drp_clk         (drp_clk    ),
    .drp_addr        (0          ),
    .drp_en          (0          ),
    .drp_datai       (0          ),
    .drp_rdy         (           ),
    .drp_datao       (           ),
    .drp_we          (0          ),
    .init_clk        (init_clk   ),
    .gt_refclk       (gt_refclk  ),
    .user_clk        (user_clk   ),
    .s_axi_tx_tdata  (m_axis_tx_tdata ),
    .s_axi_tx_tvalid (m_axis_tx_tvalid),
    .s_axi_tx_tready (m_axis_tx_tready),
    .m_axi_rx_tdata  (s_axis_rx_tdata ),
    .m_axi_rx_tvalid (s_axis_rx_tvalid)
   );
aurora_test_data aurora_test_data(

   .user_clk_out   (user_clk       ),
   .user_reset_out (!(channel_up&&lane_up)),
   .m_axis_tready  (m_axis_tx_tready  ),
   .m_axis_tvalid  (m_axis_tx_tvalid  ),
   .m_axis_tdata   (m_axis_tx_tdata   )
);

ila_0 ila_0 (
	.clk(user_clk),
	.probe0({
    m_axis_tx_tvalid,
    m_axis_tx_tready,
    m_axis_tx_tdata ,
    s_axis_rx_tvalid, 
    s_axis_rx_tdata ,
    hard_err   ,
    soft_err   ,
    channel_up ,
    lane_up    
    }) 
);

endmodule
