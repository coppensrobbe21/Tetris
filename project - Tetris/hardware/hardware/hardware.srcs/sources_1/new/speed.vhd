----------------------------------------------------------------------------------
-- This component accelerates the speed of the game when asked
----------------------------------------------------------------------------------



library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity speed is
    Port ( 
        level       : in std_logic_vector(2 downto 0);
        clock_4Hz   : in std_logic;
        speed       : out integer
    );
end speed;

architecture Behavioral of speed is

begin

process(clock_4Hz)
    variable limit : integer;
begin
    if rising_edge(clock_4Hz) then
        -- bepaal de drempelwaarde op basis van level
        case level is
            when "000" => speed <= 2;
            when "001" => speed <= 3;
            when "010" => speed <= 4;
            when "011" => speed <= 5;
            when "100" => speed <= 6;
            when "101" => speed <= 7;
            when "110" => speed <= 8;
            when others => speed <= 9;
        end case;
    end if;
end process;

end Behavioral;
