library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package block_pkg is
    -- amount of different blocks
    constant BLOCK_TYPES : integer := 7;

    -- pixel mask (1-bit) voor blokvorm
    type block_mask is array(0 to 14, 0 to 14) of std_logic;
    
    -- packed for ROM
    subtype mask_word is std_logic_vector(224 downto 0);
    
    type mask_rom_type is array(0 to BLOCK_TYPES - 1) of mask_word;

    -- kleurwaarden voor colorize (per block)
    type rgb4 is record
        r : std_logic_vector(3 downto 0);
        g : std_logic_vector(3 downto 0);
        b : std_logic_vector(3 downto 0);
    end record;
    
    type block_color_array is array(0 to BLOCK_TYPES -1) of rgb4;

end package block_pkg;
