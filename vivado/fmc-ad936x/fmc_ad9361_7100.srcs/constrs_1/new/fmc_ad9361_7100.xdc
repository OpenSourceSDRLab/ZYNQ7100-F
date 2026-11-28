# constraints
# ad9361

set_property  -dict {PACKAGE_PIN  U26   IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_clk_in_p]        ; ## FMC_LPC_LA00_CC_P
set_property  -dict {PACKAGE_PIN  U27   IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_clk_in_n]        ; ## FMC_LPC_LA00_CC_N
set_property  -dict {PACKAGE_PIN  AB27  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_frame_in_p]      ; ## FMC_LPC_LA01_CC_P
set_property  -dict {PACKAGE_PIN  AC27  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_frame_in_n]      ; ## FMC_LPC_LA01_CC_N
set_property  -dict {PACKAGE_PIN  AK27  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[0]]    ; ## FMC_LPC_LA02_P
set_property  -dict {PACKAGE_PIN  AK28  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[0]]    ; ## FMC_LPC_LA02_N
set_property  -dict {PACKAGE_PIN  AJ28  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[1]]    ; ## FMC_LPC_LA03_P
set_property  -dict {PACKAGE_PIN  AJ29  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[1]]    ; ## FMC_LPC_LA03_N
set_property  -dict {PACKAGE_PIN  AH26  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[2]]    ; ## FMC_LPC_LA04_P
set_property  -dict {PACKAGE_PIN  AH27  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[2]]    ; ## FMC_LPC_LA04_N
set_property  -dict {PACKAGE_PIN  AG26  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[3]]    ; ## FMC_LPC_LA05_P
set_property  -dict {PACKAGE_PIN  AG27  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[3]]    ; ## FMC_LPC_LA05_N
set_property  -dict {PACKAGE_PIN  AJ30  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[4]]    ; ## FMC_LPC_LA06_P
set_property  -dict {PACKAGE_PIN  AK30  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[4]]    ; ## FMC_LPC_LA06_N
set_property  -dict {PACKAGE_PIN  AD30  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_p[5]]    ; ## FMC_LPC_LA07_P
set_property  -dict {PACKAGE_PIN  AE30  IOSTANDARD LVDS_25 DIFF_TERM TRUE} [get_ports rx_data_in_n[5]]    ; ## FMC_LPC_LA07_N
set_property  -dict {PACKAGE_PIN  AF30  IOSTANDARD LVDS_25} [get_ports tx_clk_out_p]                      ; ## FMC_LPC_LA08_P
set_property  -dict {PACKAGE_PIN  AG30  IOSTANDARD LVDS_25} [get_ports tx_clk_out_n]                      ; ## FMC_LPC_LA08_N
set_property  -dict {PACKAGE_PIN  AF29  IOSTANDARD LVDS_25} [get_ports tx_frame_out_p]                    ; ## FMC_LPC_LA09_P
set_property  -dict {PACKAGE_PIN  AG29  IOSTANDARD LVDS_25} [get_ports tx_frame_out_n]                    ; ## FMC_LPC_LA09_N
set_property  -dict {PACKAGE_PIN  Y28   IOSTANDARD LVDS_25} [get_ports tx_data_out_p[0]]                  ; ## FMC_LPC_LA11_P
set_property  -dict {PACKAGE_PIN  AA29  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[0]]                  ; ## FMC_LPC_LA11_N
set_property  -dict {PACKAGE_PIN  AC26  IOSTANDARD LVDS_25} [get_ports tx_data_out_p[1]]                  ; ## FMC_LPC_LA12_P
set_property  -dict {PACKAGE_PIN  AD26  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[1]]                  ; ## FMC_LPC_LA12_N
set_property  -dict {PACKAGE_PIN  AE25  IOSTANDARD LVDS_25} [get_ports tx_data_out_p[2]]                  ; ## FMC_LPC_LA13_P
set_property  -dict {PACKAGE_PIN  AF25  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[2]]                  ; ## FMC_LPC_LA13_N
set_property  -dict {PACKAGE_PIN  AE27  IOSTANDARD LVDS_25} [get_ports tx_data_out_p[3]]                  ; ## FMC_LPC_LA10_P
set_property  -dict {PACKAGE_PIN  AF27  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[3]]                  ; ## FMC_LPC_LA10_N
set_property  -dict {PACKAGE_PIN  AB29  IOSTANDARD LVDS_25} [get_ports tx_data_out_p[4]]                  ; ## FMC_LPC_LA14_P
set_property  -dict {PACKAGE_PIN  AB30  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[4]]                  ; ## FMC_LPC_LA14_N
set_property  -dict {PACKAGE_PIN  AA27  IOSTANDARD LVDS_25} [get_ports tx_data_out_p[5]]                  ; ## FMC_LPC_LA15_P
set_property  -dict {PACKAGE_PIN  AA28  IOSTANDARD LVDS_25} [get_ports tx_data_out_n[5]]                  ; ## FMC_LPC_LA15_N

set_property  -dict {PACKAGE_PIN  Y30   IOSTANDARD LVCMOS25} [get_ports gpio_status[0]]                   ; ## FMC_LPC_LA20_P
set_property  -dict {PACKAGE_PIN  AA30  IOSTANDARD LVCMOS25} [get_ports gpio_status[1]]                   ; ## FMC_LPC_LA20_N
set_property  -dict {PACKAGE_PIN  V28   IOSTANDARD LVCMOS25} [get_ports gpio_status[2]]                   ; ## FMC_LPC_LA21_P
set_property  -dict {PACKAGE_PIN  V29   IOSTANDARD LVCMOS25} [get_ports gpio_status[3]]                   ; ## FMC_LPC_LA21_N
set_property  -dict {PACKAGE_PIN  V27   IOSTANDARD LVCMOS25} [get_ports gpio_status[4]]                   ; ## FMC_LPC_LA22_P
set_property  -dict {PACKAGE_PIN  W28   IOSTANDARD LVCMOS25} [get_ports gpio_status[5]]                   ; ## FMC_LPC_LA22_N
set_property  -dict {PACKAGE_PIN  W25   IOSTANDARD LVCMOS25} [get_ports gpio_status[6]]                   ; ## FMC_LPC_LA23_P
set_property  -dict {PACKAGE_PIN  W26   IOSTANDARD LVCMOS25} [get_ports gpio_status[7]]                   ; ## FMC_LPC_LA23_N
set_property  -dict {PACKAGE_PIN  T29   IOSTANDARD LVCMOS25} [get_ports gpio_ctl[0]]                      ; ## FMC_LPC_LA24_P
set_property  -dict {PACKAGE_PIN  U29   IOSTANDARD LVCMOS25} [get_ports gpio_ctl[1]]                      ; ## FMC_LPC_LA24_N
set_property  -dict {PACKAGE_PIN  R27   IOSTANDARD LVCMOS25} [get_ports gpio_ctl[2]]                      ; ## FMC_LPC_LA25_P
set_property  -dict {PACKAGE_PIN  T27   IOSTANDARD LVCMOS25} [get_ports gpio_ctl[3]]                      ; ## FMC_LPC_LA25_N
set_property  -dict {PACKAGE_PIN  W29   IOSTANDARD LVCMOS25} [get_ports gpio_en_agc]                      ; ## FMC_LPC_LA19_P
set_property  -dict {PACKAGE_PIN  W30   IOSTANDARD LVCMOS25} [get_ports gpio_sync]                        ; ## FMC_LPC_LA19_N
set_property  -dict {PACKAGE_PIN  N26   IOSTANDARD LVCMOS25} [get_ports gpio_resetb]                      ; ## FMC_LPC_LA28_P
set_property  -dict {PACKAGE_PIN  Y26   IOSTANDARD LVCMOS25} [get_ports enable]                           ; ## FMC_LPC_LA16_P
set_property  -dict {PACKAGE_PIN  Y27   IOSTANDARD LVCMOS25} [get_ports txnrx]                            ; ## FMC_LPC_LA16_N

set_property  -dict {PACKAGE_PIN  T30  IOSTANDARD LVCMOS25  PULLTYPE PULLUP} [get_ports spi0_csn_0_o]    ; ## FMC_LPC_LA26_P
set_property  -dict {PACKAGE_PIN  U30  IOSTANDARD LVCMOS25} [get_ports spi0_clk_o]                       ; ## FMC_LPC_LA26_N
set_property  -dict {PACKAGE_PIN  T24  IOSTANDARD LVCMOS25} [get_ports spi0_sdo_o]                       ; ## FMC_LPC_LA27_P
set_property  -dict {PACKAGE_PIN  T25  IOSTANDARD LVCMOS25} [get_ports spi0_sdi_i]                       ; ## FMC_LPC_LA27_N

set_property  -dict {PACKAGE_PIN  AC21   IOSTANDARD LVCMOS33} [get_ports iic_fmc_scl_io]
set_property  -dict {PACKAGE_PIN  W23    IOSTANDARD LVCMOS33} [get_ports iic_fmc_sda_io]

create_clock -name rx_clk       -period  4 [get_ports rx_clk_in_p]
create_clock -name spi0_clk      -period 40   [get_pins -hier */EMIOSPI0SCLKO]

