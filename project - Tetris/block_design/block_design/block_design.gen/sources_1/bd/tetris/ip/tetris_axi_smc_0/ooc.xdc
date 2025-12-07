# aclk {FREQ_HZ 100000000 CLK_DOMAIN tetris_clk_wiz_1_0_clk_out1 PHASE 0.0} aclk1 {FREQ_HZ 100000000 CLK_DOMAIN tetris_s00_axi_aclk_0 PHASE 0.0}
# Clock Domain: tetris_clk_wiz_1_0_clk_out1
create_clock -name aclk -period 10.000 [get_ports aclk]
# Clock Domain: tetris_s00_axi_aclk_0
create_clock -name aclk1 -period 10.000 [get_ports aclk1]
# Generated clocks
