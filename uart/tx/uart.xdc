#  /$$      /$$             /$$                           /$$               /$$       /$$
# | $$$    /$$$            | $$                          | $$              | $$      | $$
# | $$$$  /$$$$  /$$$$$$  /$$$$$$    /$$$$$$   /$$$$$$$ /$$$$$$    /$$$$$$ | $$$$$$$ | $$  /$$$$$$
# | $$ $$/$$ $$ /$$__  $$|_  $$_/   |____  $$ /$$_____/|_  $$_/   |____  $$| $$__  $$| $$ /$$__  $$
# | $$  $$$| $$| $$$$$$$$  | $$      /$$$$$$$|  $$$$$$   | $$      /$$$$$$$| $$  \ $$| $$| $$$$$$$$
# | $$\  $ | $$| $$_____/  | $$ /$$ /$$__  $$ \____  $$  | $$ /$$ /$$__  $$| $$  | $$| $$| $$_____/
# | $$ \/  | $$|  $$$$$$$  |  $$$$/|  $$$$$$$ /$$$$$$$/  |  $$$$/|  $$$$$$$| $$$$$$$/| $$|  $$$$$$$
# |__/     |__/ \_______/   \___/   \_______/|_______/    \___/   \_______/|_______/ |__/ \_______/

## Clock signal
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Buttons
set_property -dict { PACKAGE_PIN U18  IOSTANDARD LVCMOS33 } [get_ports btn]
set_property -dict { PACKAGE_PIN T17  IOSTANDARD LVCMOS33 } [get_ports rst]

## USB-RS232 Interface
set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports rx]
set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports tx]

## Configuration options
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]
