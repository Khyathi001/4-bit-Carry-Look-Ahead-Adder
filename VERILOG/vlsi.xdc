set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports {clk}]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets clk_IBUF]


set_property -dict {PACKAGE_PIN P1 IOSTANDARD LVCMOS33} [get_ports {b4}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {b3}]
set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {b2}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {b1}]

set_property -dict {PACKAGE_PIN T1 IOSTANDARD LVCMOS33} [get_ports {a4}]
set_property -dict {PACKAGE_PIN T2 IOSTANDARD LVCMOS33} [get_ports {a3}]
set_property -dict {PACKAGE_PIN U1 IOSTANDARD LVCMOS33} [get_ports {a2}]
set_property -dict {PACKAGE_PIN U2 IOSTANDARD LVCMOS33} [get_ports {a1}]

set_property -dict {PACKAGE_PIN V2 IOSTANDARD LVCMOS33} [get_ports {c0}]




set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS33} [get_ports {s1}]  
set_property -dict {PACKAGE_PIN B14 IOSTANDARD LVCMOS33} [get_ports {s2}]  
set_property -dict {PACKAGE_PIN A13 IOSTANDARD LVCMOS33} [get_ports {s3}]  
set_property -dict {PACKAGE_PIN B13 IOSTANDARD LVCMOS33} [get_ports {s4}] 


set_property -dict {PACKAGE_PIN E12 IOSTANDARD LVCMOS33} [get_ports {c4}]