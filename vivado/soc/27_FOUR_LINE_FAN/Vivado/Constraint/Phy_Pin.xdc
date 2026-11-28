# Compress the bitstream
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

set_property PACKAGE_PIN Y21 [get_ports fan_tach]
set_property PACKAGE_PIN W21 [get_ports fan_pwm]

set_property IOSTANDARD LVCMOS33 [get_ports fan_tach]
set_property IOSTANDARD LVCMOS33 [get_ports fan_pwm]
