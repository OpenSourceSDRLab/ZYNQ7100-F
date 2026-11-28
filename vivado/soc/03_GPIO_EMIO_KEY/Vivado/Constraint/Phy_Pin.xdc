# PL KEY pin constraints
set_property PACKAGE_PIN AJ18 [get_ports {GPIO_KEY_LED_tri_io[4]}]
set_property PACKAGE_PIN AE17 [get_ports {GPIO_KEY_LED_tri_io[5]}]
set_property PACKAGE_PIN AF17 [get_ports {GPIO_KEY_LED_tri_io[6]}]
set_property PACKAGE_PIN AF18 [get_ports {GPIO_KEY_LED_tri_io[7]}]

# PL KEY I/O standard constraints
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[4]}]

# PL LED pin constraints
set_property PACKAGE_PIN AC16 [get_ports {GPIO_KEY_LED_tri_io[0]}]
set_property PACKAGE_PIN AC17 [get_ports {GPIO_KEY_LED_tri_io[1]}]
set_property PACKAGE_PIN AH18 [get_ports {GPIO_KEY_LED_tri_io[2]}]
set_property PACKAGE_PIN AE18 [get_ports {GPIO_KEY_LED_tri_io[3]}]

# PL LED I/O standard constraints
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {GPIO_KEY_LED_tri_io[3]}]