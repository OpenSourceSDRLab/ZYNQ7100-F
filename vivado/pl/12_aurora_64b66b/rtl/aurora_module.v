`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/06 20:55:13
// Design Name: 
// Module Name: aurora_module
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


module aurora_module(
     output hard_err,
     output soft_err,
     output channel_up,
     output lane_up,

     output txp,
     output txn,
     
     input  rxp,
     input  rxn,
     //reset ctrl
     input  reset ,
     input  gt_reset,
     //vio ctrl
     input [2:0] loopback,
     input  power_down,
     //drp ctrl
     input        drp_clk  ,

     //clk
     input        init_clk ,
     input        gt_refclk,
     output       user_clk ,
     //user port
     input [63:0]  s_axi_tx_tdata   ,
     input         s_axi_tx_tvalid  ,
     output        s_axi_tx_tready  ,
     output [63:0] m_axi_rx_tdata   ,
     output        m_axi_rx_tvalid
    );



      
      aurora_64b66b_0 aurora_64b66b_0 (
        .rxp(rxp),                                          // input wire [0 : 0] rxp
        .rxn(rxn),                                          // input wire [0 : 0] rxn
        .refclk1_in(gt_refclk),                            // input wire refclk1_in
        .reset_pb(reset),                                // input wire reset_pb
        .power_down(power_down),                            // input wire power_down
        .pma_init(gt_reset),                                // input wire pma_init
        .loopback(0),                                // input wire [2 : 0] loopback
        .txp(txp),                                          // output wire [0 : 0] txp
        .txn(txn),                                          // output wire [0 : 0] txn
        .hard_err(hard_err),                                // output wire hard_err
        .soft_err(soft_err),                                // output wire soft_err
        .channel_up(channel_up),                            // output wire channel_up
        .lane_up(lane_up),                                  // output wire [0 : 0] lane_up
        .tx_out_clk(),                            // output wire tx_out_clk
        .drp_clk_in(drp_clk),                            // input wire drp_clk_in
        .gt_pll_lock(),                          // output wire gt_pll_lock
        .s_axi_tx_tdata(s_axi_tx_tdata),                    // input wire [0 : 63] s_axi_tx_tdata
        .s_axi_tx_tvalid(s_axi_tx_tvalid),                  // input wire s_axi_tx_tvalid
        .s_axi_tx_tready(s_axi_tx_tready),                  // output wire s_axi_tx_tready
        .m_axi_rx_tdata(m_axi_rx_tdata),                    // output wire [0 : 63] m_axi_rx_tdata
        .m_axi_rx_tvalid(m_axi_rx_tvalid),                  // output wire m_axi_rx_tvalid
        .mmcm_not_locked_out(),          // output wire mmcm_not_locked_out
        .drpaddr_in(0),                            // input wire [8 : 0] drpaddr_in
        .drpdi_in(0),                                // input wire [15 : 0] drpdi_in
        .qpll_drpaddr_in(0),                  // input wire [7 : 0] qpll_drpaddr_in
        .qpll_drpdi_in(0),                      // input wire [15 : 0] qpll_drpdi_in
        .drprdy_out(),                            // output wire drprdy_out
        .drpen_in(0),                                // input wire drpen_in
        .drpwe_in(0),                                // input wire drpwe_in
        .qpll_drprdy_out(),                  // output wire qpll_drprdy_out
        .qpll_drpen_in(0),                      // input wire qpll_drpen_in
        .qpll_drpwe_in(0),                      // input wire qpll_drpwe_in
        .drpdo_out(),                              // output wire [15 : 0] drpdo_out
        .qpll_drpdo_out(),                    // output wire [15 : 0] qpll_drpdo_out
        .init_clk(init_clk),                                // input wire init_clk
        .link_reset_out(),                    // output wire link_reset_out
        .user_clk_out(user_clk),                        // output wire user_clk_out
        .sync_clk_out(),                        // output wire sync_clk_out
        .gt_qpllclk_quad1_out(),        // output wire gt_qpllclk_quad1_out
        .gt_qpllrefclk_quad1_out(),  // output wire gt_qpllrefclk_quad1_out
        .gt_qpllrefclklost_out(),      // output wire gt_qpllrefclklost_out
        .gt_qplllock_out(),                  // output wire gt_qplllock_out
        .gt_rxcdrovrden_in(0),              // input wire gt_rxcdrovrden_in
        .sys_reset_out(),                      // output wire sys_reset_out
        .gt_reset_out()                        // output wire gt_reset_out
      );
endmodule
