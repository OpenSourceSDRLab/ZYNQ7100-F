# PL KEY pin constraints
set_property PACKAGE_PIN AJ18 [get_ports {GPIO_KEY_tri_i[0]}]
set_property PACKAGE_PIN AE17 [get_ports {GPIO_KEY_tri_i[1]}]
set_property PACKAGE_PIN AF17 [get_ports {GPIO_KEY_tri_i[2]}]
set_property PACKAGE_PIN AF18 [get_ports {GPIO_KEY_tri_i[3]}]

# PL KEY I/O standard constraints
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_tri_i[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_tri_i[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_tri_i[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_tri_i[3]}]

# PL LED pin constraints
set_property PACKAGE_PIN AC16 [get_ports {GPIO_EMIO_LED_tri_io[0]}]
set_property PACKAGE_PIN AC17 [get_ports {GPIO_EMIO_LED_tri_io[1]}]
set_property PACKAGE_PIN AH18 [get_ports {GPIO_EMIO_LED_tri_io[2]}]
set_property PACKAGE_PIN AE18 [get_ports {GPIO_EMIO_LED_tri_io[3]}]

# PL LED I/O standard constraints
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_EMIO_LED_tri_io[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_EMIO_LED_tri_io[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_EMIO_LED_tri_io[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_EMIO_LED_tri_io[3]}]