----------------------------------------------------------------------------------
-- This component converts the all the inputs to a single output
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity input_movement is
    Port (
         left       : in std_logic;
         right      : in std_logic;
         fast_down  : in std_logic;
         full_down  : in std_logic;
         clk        : in std_logic;
         x_off      : out integer := 0;
         y_off      : out integer := 0
     );
end input_movement;

architecture Behavioral of input_movement is

    signal count        : integer := 0;

begin

    process(clk)
    begin
        if rising_edge(clk) then
        
            -- teller
            count <= count + 1;

            -- default waarden elke cycle
            x_off <= 0;
            y_off <= 0;

            -- elke 3 ticks nieuwe offset toegestaan
            if (count mod 2) = 0 then
                if left = '1' then
                    x_off <= -15;
                elsif right = '1' then
                    x_off <= 15;
                end if;

                if fast_down = '1' then
                    y_off <= 15;
                elsif full_down = '1' then
                    y_off <= -15;
                end if;
            end if;
        end if;
    end process;
    
end Behavioral;
