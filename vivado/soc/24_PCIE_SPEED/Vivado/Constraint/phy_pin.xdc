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
set_property PACKAGE_PIN AC17 [get_ports pcie_link_up]
set_property IOSTANDARD LVCMOS33 [get_ports DDR_init]
set_property IOSTANDARD LVCMOS33 [get_ports pcie_link_up]

# BAR0 function
set_property PACKAGE_PIN AJ18 [get_ports {user_key_tri_i[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {user_key_tri_i[0]}]
set_property PACKAGE_PIN AH18 [get_ports {user_led_tri_o[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {user_led_tri_o[0]}]