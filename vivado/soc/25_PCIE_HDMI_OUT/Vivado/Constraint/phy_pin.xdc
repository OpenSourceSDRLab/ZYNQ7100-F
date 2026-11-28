# Compress the bitstream
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

# PCIe reset
set_property PACKAGE_PIN AC18 [get_ports pcie_rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports pcie_rst_n]

# PCIe 100 MHz reference clock
set_property PACKAGE_PIN U8 [get_ports {pcie_ref_clk_p[0]}]

# PCIe GT pins
set_property PACKAGE_PIN AC4 [get_ports {pcie_mgt_rxp[3]}]
set_property PACKAGE_PIN AB2 [get_ports {pcie_mgt_txp[3]}]
set_property PACKAGE_PIN AB6 [get_ports {pcie_mgt_rxp[2]}]
set_property PACKAGE_PIN Y2 [get_ports {pcie_mgt_txp[2]}]
set_property PACKAGE_PIN Y6 [get_ports {pcie_mgt_rxp[1]}]
set_property PACKAGE_PIN W4 [get_ports {pcie_mgt_txp[1]}]
set_property PACKAGE_PIN AA4 [get_ports {pcie_mgt_rxp[0]}]
set_property PACKAGE_PIN V2 [get_ports {pcie_mgt_txp[0]}]

# DDR calibration done and XDMA link signals, to PL LEDs
set_property PACKAGE_PIN AC16 [get_ports DDR_init]
set_property PACKAGE_PIN AC17 [get_ports user_link_up]
set_property IOSTANDARD LVCMOS33 [get_ports DDR_init]
set_property IOSTANDARD LVCMOS33 [get_ports user_link_up]

# BAR 0 address
set_property PACKAGE_PIN AH18 [get_ports {user_led_tri_o[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {user_led_tri_o[0]}]

# HDMI clock constraint
set_property PACKAGE_PIN F14 [get_ports hdmi_out_clk]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_out_clk]

# ADV7511 configuration pin constraints
set_property PACKAGE_PIN H14 [get_ports hdmi_i2c_scl_io]
set_property PACKAGE_PIN K15 [get_ports hdmi_i2c_sda_io]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_i2c_scl_io]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_i2c_sda_io]

# ADV7511 video control signal constraints
set_property PACKAGE_PIN J14 [get_ports hdmi_out_de]
set_property PACKAGE_PIN C14 [get_ports hdmi_out_hs]
set_property PACKAGE_PIN C16 [get_ports hdmi_out_vs]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_out_de]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_out_hs]
set_property IOSTANDARD LVCMOS18 [get_ports hdmi_out_vs]

# ADV7511 video data signal constraints
set_property PACKAGE_PIN H16 [get_ports {hdmi_out_data[23]}]
set_property PACKAGE_PIN J16 [get_ports {hdmi_out_data[22]}]
set_property PACKAGE_PIN C17 [get_ports {hdmi_out_data[21]}]
set_property PACKAGE_PIN B17 [get_ports {hdmi_out_data[20]}]
set_property PACKAGE_PIN A17 [get_ports {hdmi_out_data[19]}]
set_property PACKAGE_PIN B16 [get_ports {hdmi_out_data[18]}]
set_property PACKAGE_PIN D15 [get_ports {hdmi_out_data[17]}]
set_property PACKAGE_PIN B15 [get_ports {hdmi_out_data[16]}]
set_property PACKAGE_PIN J15 [get_ports {hdmi_out_data[15]}]
set_property PACKAGE_PIN A15 [get_ports {hdmi_out_data[14]}]
set_property PACKAGE_PIN C13 [get_ports {hdmi_out_data[13]}]
set_property PACKAGE_PIN G16 [get_ports {hdmi_out_data[12]}]
set_property PACKAGE_PIN F15 [get_ports {hdmi_out_data[11]}]
set_property PACKAGE_PIN G15 [get_ports {hdmi_out_data[10]}]
set_property PACKAGE_PIN J13 [get_ports {hdmi_out_data[9]}]
set_property PACKAGE_PIN H13 [get_ports {hdmi_out_data[8]}]
set_property PACKAGE_PIN D14 [get_ports {hdmi_out_data[7]}]
set_property PACKAGE_PIN G14 [get_ports {hdmi_out_data[6]}]
set_property PACKAGE_PIN E15 [get_ports {hdmi_out_data[5]}]
set_property PACKAGE_PIN E16 [get_ports {hdmi_out_data[4]}]
set_property PACKAGE_PIN D16 [get_ports {hdmi_out_data[3]}]
set_property PACKAGE_PIN F17 [get_ports {hdmi_out_data[2]}]
set_property PACKAGE_PIN E17 [get_ports {hdmi_out_data[1]}]
set_property PACKAGE_PIN K13 [get_ports {hdmi_out_data[0]}]

set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[23]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[22]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[21]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[20]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[19]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[18]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[17]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[16]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[15]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[14]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[13]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[12]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[11]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[10]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[9]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[8]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[7]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[6]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[5]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[4]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[3]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[2]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {hdmi_out_data[0]}]