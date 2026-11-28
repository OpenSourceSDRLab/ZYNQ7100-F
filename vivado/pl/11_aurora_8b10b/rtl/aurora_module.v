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
     input [8: 0] drp_addr ,
     input        drp_en   ,
     input [15:0] drp_datai,
     output       drp_rdy  ,
     output[15:0] drp_datao,
     input        drp_we   ,
     //clk
     input        init_clk ,
     input        gt_refclk,
     output       user_clk ,
     //user port
     input [15:0]  s_axi_tx_tdata   ,
     input         s_axi_tx_tvalid  ,
     output        s_axi_tx_tready  ,
     output [15:0] m_axi_rx_tdata   ,
     output        m_axi_rx_tvalid
    );


    aurora_8b10b_0 aurora_8b10b_0 (
        .s_axi_tx_tdata            (s_axi_tx_tdata ),                    // input wire [0 : 15] s_axi_tx_tdata
        .s_axi_tx_tvalid           (s_axi_tx_tvalid),                    // input wire s_axi_tx_tvalid
        .s_axi_tx_tready           (s_axi_tx_tready),                    // output wire s_axi_tx_tready
        .m_axi_rx_tdata            (m_axi_rx_tdata),                     // output wire [0 : 15] m_axi_rx_tdata
        .m_axi_rx_tvalid           (m_axi_rx_tvalid),                    // output wire m_axi_rx_tvalid
        .hard_err                  (hard_err),                                // output wire hard_err
        .soft_err                  (soft_err),                                // output wire soft_err
        .channel_up                (channel_up),                            // output wire channel_up
        .lane_up                   (lane_up),                                  // output wire [0 : 0] lane_up
        .txp                       (txp),                                          // output wire [0 : 0] txp
        .txn                       (txn),                                          // output wire [0 : 0] txn
        .reset                     (reset),                                      // input wire reset
        .gt_reset                  (gt_reset),                                // input wire gt_reset
        .loopback                  (loopback),                                // input wire [2 : 0] loopback
        .rxp                       (rxp),                                          // input wire [0 : 0] rxp
        .rxn                       (rxn),                                          // input wire [0 : 0] rxn
        .drpclk_in                 (drp_clk),                              // input wire drpclk_in
        .drpaddr_in                (0),                            // input wire [8 : 0] drpaddr_in
        .drpen_in                  (0),                                // input wire drpen_in
        .drpdi_in                  (0),                                // input wire [15 : 0] drpdi_in
        .drprdy_out                (),                            // output wire drprdy_out
        .drpdo_out                 (),                              // output wire [15 : 0] drpdo_out
        .drpwe_in                  (0),                                // input wire drpwe_in
        .power_down                (power_down),                            // input wire power_down
        .tx_lock                   (),                                  // output wire tx_lock
        .tx_resetdone_out          (),                // output wire tx_resetdone_out
        .rx_resetdone_out          (),                // output wire rx_resetdone_out
        .link_reset_out            (),                    // output wire link_reset_out
        .init_clk_in               (init_clk    ),                          // input wire init_clk_in
        .user_clk_out              (user_clk    ),                        // output wire user_clk_out
        .pll_not_locked_out        (),            // output wire pll_not_locked_out
        .sys_reset_out             (),                      // output wire sys_reset_out
        .gt_refclk1                (gt_refclk   ),                            // input wire gt_refclk1
        .sync_clk_out              (),                        // output wire sync_clk_out
        .gt_reset_out              (),                        // output wire gt_reset_out
        .gt0_qplllock_out          (),                // output wire gt0_qplllock_out
        .gt0_qpllrefclklost_out    (),    // output wire gt0_qpllrefclklost_out
        .gt_qpllclk_quad1_out      (),        // output wire gt_qpllclk_quad1_out
        .gt_qpllrefclk_quad1_out   ()  // output wire gt_qpllrefclk_quad1_out
      );
endmodule
