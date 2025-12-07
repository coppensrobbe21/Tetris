transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/xil_defaultlib
vlib riviera/blk_mem_gen_v8_4_11

vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib
vmap blk_mem_gen_v8_4_11 riviera/blk_mem_gen_v8_4_11

vlog -work xpm  -incr "+incdir+../../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../ipstatic" -l xpm -l xil_defaultlib -l blk_mem_gen_v8_4_11 \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../ipstatic" -l xpm -l xil_defaultlib -l blk_mem_gen_v8_4_11 \
"../../../hardware.gen/sources_1/ip/clock_25MHz/clock_25MHz_clk_wiz.v" \
"../../../hardware.gen/sources_1/ip/clock_25MHz/clock_25MHz.v" \

vlog -work blk_mem_gen_v8_4_11  -incr -v2k5 "+incdir+../../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../ipstatic" -l xpm -l xil_defaultlib -l blk_mem_gen_v8_4_11 \
"../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" "+incdir+../../ipstatic" -l xpm -l xil_defaultlib -l blk_mem_gen_v8_4_11 \
"../../../hardware.gen/sources_1/ip/block_rom/sim/block_rom.v" \
"../../../hardware.gen/sources_1/ip/numbers/sim/numbers.v" \
"../../../hardware.gen/sources_1/ip/background/sim/background.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../hardware.srcs/sources_1/new/LFSR.vhd" \
"../../../hardware.srcs/sources_1/new/PRBS.vhd" \
"../../../hardware.srcs/sources_1/new/clock_devider.vhd" \
"../../../hardware.srcs/sources_1/new/vga.vhd" \
"../../../hardware.srcs/sources_1/new/hardware.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

