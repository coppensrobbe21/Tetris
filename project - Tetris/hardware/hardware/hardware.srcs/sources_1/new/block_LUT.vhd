----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/18/2025 04:08:04 PM
-- Design Name: 
-- Module Name: block_LUT - Behavioral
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
use IEEE.numeric_std.all;
use work.block_pkg.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity block_LUT is

    Port ( 
        get_block : in std_logic_vector(2 downto 0);
        clk : in std_logic;
        mask_row : out std_logic_vector(14 downto 0);
        row_index : in integer range 0 to 14
    );
end block_LUT;

architecture Behavioral of block_LUT is

    signal row_addr : unsigned(3 downto 0);
    signal rom_data : std_logic_vector(14 downto 0);
    
    component block_rom
        port(
            clk  : in  std_logic;
            addr : in  unsigned(3 downto 0);
            data : out std_logic_vector(14 downto 0)
        );
    end component;

begin

--    which_color : process(get_block)
--    begin
--        case get_block is
--            when "000" => -- blue block
--                main_color <= ("0000","0000","1000"); -- (red, green, blue) (0,0,8)
--                side_color <= ("0000","0011","1111"); --(0,3,15)
                
--            when "001" => -- orange block
--                main_color <= ("0000","0100","1101"); -- (0,4,13)
--                side_color <= ("0000","1001","1111"); -- (0,9,15)
                
--            when "010" => -- light blue block
--                main_color <= ("0100","1100","1111"); -- (4,12,15)
--                side_color <= ("0101","1111","1111"); -- (5,15,15)
                
--            when "011" => -- yellow block
--                main_color <= ("1101","1111","0000"); -- (13,15,0)
--                side_color <= ("1101","1111","0101"); -- (13,15,5)
                
--            when "100" => -- purple block
--                main_color <= ("1011","0000","1111"); -- (11,0,15)
--                side_color <= ("1010","0101","1111"); -- (10,5,15)
                
--            when "101" => -- green block
--                main_color <= ("0000","1011","0000"); -- (0,11,0) 
--                side_color <= ("0011","1110","0011"); -- (3,14,3)
                
--            when "110" => -- red block
--                main_color <= ("1111","0000","0000"); -- (15,0,0)
--                side_color <= ("1100","0011","0011"); -- (12,3,3)
                
--            when others => -- no block
--                main_color <= ("0000","0000","0000"); -- (0,0,0)
--                side_color <= ("0000","0000","0000"); -- (0,0,0)
--        end case;
--    end process;
    
--    teken : process(main_color, side_color)
--    begin
--        for i in 0 to 14 loop
--            for j in 0 to 14 loop

--                -- rand 2 pixels dik
--                if (i < 2 or i > 12 or j < 2 or j > 12) then
--                    info_next(i,j).r <= side_color(0);
--                    info_next(i,j).g <= side_color(1);
--                    info_next(i,j).b <= side_color(2);
--                else
--                    info_next(i,j).r <= main_color(0);
--                    info_next(i,j).g <= main_color(1);
--                    info_next(i,j).b <= main_color(2);
--                end if;

--            end loop;
--        end loop;
--    end process;

    unpackk: process(raw_block)
    begin
        for i in 0 to 14 loop
            for j in 0 to 14 loop
                mask_out(i,j) <= raw_word(i*15 + j);
            end loop;
        end loop;
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            raw_word <= mask_rom(to_integert(unsigned(block_id)));
        end if;
    end process;

end Behavioral;
