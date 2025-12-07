--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
--Date        : Sun Dec  7 14:28:37 2025
--Host        : XANDERDESAE6EEE running 64-bit major release  (build 9200)
--Command     : generate_target tetris_wrapper.bd
--Design      : tetris_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity tetris_wrapper is
  port (
    blue_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk_0 : in STD_LOGIC;
    diff_clock_rtl_clk_n : in STD_LOGIC;
    diff_clock_rtl_clk_p : in STD_LOGIC;
    fast_down_0 : in STD_LOGIC;
    full_down_0 : in STD_LOGIC;
    green_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync_0 : out STD_LOGIC;
    left_0 : in STD_LOGIC;
    red_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    reset : in STD_LOGIC;
    reset_0 : in STD_LOGIC;
    right_0 : in STD_LOGIC;
    rotate_0 : in STD_LOGIC;
    s00_axi_aclk_0 : in STD_LOGIC;
    start_0 : in STD_LOGIC;
    usb_uart_rxd : in STD_LOGIC;
    usb_uart_txd : out STD_LOGIC;
    vsync_0 : out STD_LOGIC
  );
end tetris_wrapper;

architecture STRUCTURE of tetris_wrapper is
  component tetris is
  port (
    usb_uart_rxd : in STD_LOGIC;
    usb_uart_txd : out STD_LOGIC;
    left_0 : in STD_LOGIC;
    right_0 : in STD_LOGIC;
    fast_down_0 : in STD_LOGIC;
    full_down_0 : in STD_LOGIC;
    rotate_0 : in STD_LOGIC;
    clk_0 : in STD_LOGIC;
    reset_0 : in STD_LOGIC;
    start_0 : in STD_LOGIC;
    s00_axi_aclk_0 : in STD_LOGIC;
    red_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    green_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    blue_0 : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync_0 : out STD_LOGIC;
    vsync_0 : out STD_LOGIC;
    diff_clock_rtl_clk_n : in STD_LOGIC;
    diff_clock_rtl_clk_p : in STD_LOGIC;
    reset : in STD_LOGIC
  );
  end component tetris;
begin
tetris_i: component tetris
     port map (
      blue_0(3 downto 0) => blue_0(3 downto 0),
      clk_0 => clk_0,
      diff_clock_rtl_clk_n => diff_clock_rtl_clk_n,
      diff_clock_rtl_clk_p => diff_clock_rtl_clk_p,
      fast_down_0 => fast_down_0,
      full_down_0 => full_down_0,
      green_0(3 downto 0) => green_0(3 downto 0),
      hsync_0 => hsync_0,
      left_0 => left_0,
      red_0(3 downto 0) => red_0(3 downto 0),
      reset => reset,
      reset_0 => reset_0,
      right_0 => right_0,
      rotate_0 => rotate_0,
      s00_axi_aclk_0 => s00_axi_aclk_0,
      start_0 => start_0,
      usb_uart_rxd => usb_uart_rxd,
      usb_uart_txd => usb_uart_txd,
      vsync_0 => vsync_0
    );
end STRUCTURE;
