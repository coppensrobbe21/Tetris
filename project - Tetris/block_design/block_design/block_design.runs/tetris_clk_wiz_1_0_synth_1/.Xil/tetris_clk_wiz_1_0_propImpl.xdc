set_property SRC_FILE_INFO {cfile:{y:/Soc/project - Tetris/block_design/block_design/block_design.gen/sources_1/bd/tetris/ip/tetris_clk_wiz_1_0/tetris_clk_wiz_1_0.xdc} rfile:../../../block_design.gen/sources_1/bd/tetris/ip/tetris_clk_wiz_1_0/tetris_clk_wiz_1_0.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:54 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1_p]] 0.100
