----------------------------------------------------------------------------------
-- This is the test bench for the speed of the game
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity speed_tb is
--  Port ( );
end speed_tb;

architecture Behavioral of speed_tb is

    component speed
        port(
            level       : in std_logic_vector(2 downto 0);
            clock_4Hz   : in std_logic;
            speed_clock : out std_logic
        );
    end component;
    
    signal level_tb                     : std_logic_vector(2 downto 0) := "000";
    signal clock_4Hz_tb, speed_clock_tb : std_logic := '0';

begin

    speed_inst : speed port map(level_tb, clock_4Hz_tb, speed_clock_tb);
    
clock_process : process
begin
    while true loop
        clock_4Hz_tb <= '0';
        wait for 125 ms;
        clock_4Hz_tb <= '1';
        wait for 125 ms;
    end loop;
end process;

level_process : process
begin
    while true loop
        wait for 3 sec;
        level_tb <= std_logic_vector(unsigned(level_tb) + 1);
    end loop;
end process;


end Behavioral;
