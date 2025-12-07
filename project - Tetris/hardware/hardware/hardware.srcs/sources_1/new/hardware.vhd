----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2025 02:02:18 PM
-- Design Name: 
-- Module Name: hardware - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity hardware is
    Port ( 
        -- entitys with external connection
        -- inputs
        left        : in std_logic; -- BTNL
        right       : in std_logic; -- BTNR
        fast_down   : in std_logic; -- BTNC
        full_down   : in std_logic; -- BTND
        rotate      : in std_logic; -- BTNU
        clk         : in std_logic; -- internal clock
        reset       : in std_logic; -- SW15
        start       : in std_logic; -- SW0
        -- outputs 
        red     : out std_logic_vector(3 downto 0); -- G/H/J/N-19
        green   : out std_logic_vector(3 downto 0); -- G/H/J/N-17
        blue    : out std_logic_vector(3 downto 0); -- G/H/J/N-18
        hsync   : out std_logic; -- P19
        vsync   : out std_logic; -- R19
        
        -- entitys without external connection
        nieuw       : in std_logic;
        update      : in std_logic_vector (11 downto 0);
        score       : in std_logic_vector (23 downto 0);
        new_block   : out std_logic_vector (2 downto 0)
    );
end hardware;

architecture Behavioral of hardware is

    -- all the different parts
    -- PRBS (choosing new block)
    component PRBS
        port (
            clk             : in std_logic;
            reset           : in std_logic;
            next_block_en   : in std_logic;
            random_block    : out std_logic_vector(2 downto 0)
        );
    end component;
    
    -- displaying
    component vga
        port(
            clk         : in std_logic;
            rst         : in std_logic;
            block_colors : in std_logic_vector(308*3-1 downto 0);  -- 308 blokken * 3 bits
            red         : out std_logic_vector(3 downto 0);
            grn         : out std_logic_vector(3 downto 0);
            blu         : out std_logic_vector(3 downto 0);
            hsync       : out std_logic;
            vsync       : out std_logic;
        
            score_input : in std_logic_vector(23 downto 0)
        );
    end component;
    
    -- speed of dropping block
    component speed
        port (
            level       : in std_logic_vector(2 downto 0);
            clock_4Hz   : in std_logic;
            speed       : out integer
        );
    end component;
    
    -- clocking wizard
    component clock_25MHz
        port (
            clk_out1    : out std_logic;
            reset       : in std_logic;
            locked      : out std_logic;
            clk_in1     : in std_logic
        );
    end component;
    
    -- speed of the game
    component clock_devider
        port ( 
            clock_25MHz : in std_logic;
            clock_4Hz   : out std_logic
        );
    end component;
    
    
    -- all the signals
    signal clock_25MHz_s    : std_logic;
    signal clock_4Hz        : std_logic;
    signal grid             : std_logic_vector(308*3 - 1 downto 0) := (others => '1');
    signal locatie          : integer := 0;


begin

    -- the compents
    PRBS_inst           : PRBS port map(clock_25MHz_s, reset, nieuw, new_block);
    vga_inst            : vga port map(clock_25MHz_s, reset, grid, red, green, blue, hsync, vsync, score);
    clock_25MHz_inst    : clock_25MHz port map(clock_25MHz_s, reset, open, clk);
    clock_devider_inst  : clock_devider port map(clock_25MHz_s, clock_4Hz);
    
    locatie <= TO_INTEGER(unsigned(update (8 downto 0)));
    
    block_in_grid : process(clock_25MHz_s)
    begin
        grid(3*locatie)     <= update(9);
        grid(3*locatie+1)   <= update(10);
        grid(3*locatie+2)   <= update(11);
    end process;

end Behavioral;