----------------------------------------------------------------------------------
-- This is the test bench for the clock devider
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

entity clock_devider_tb is
--  Port ( );
end clock_devider_tb;

architecture Behavioral of clock_devider_tb is

component clock_devider
        port(
            clock_25MHz : in std_logic;
            clock_4Hz   : out std_logic
        );
    end component;
    
    signal clock_25MHz_tb, clock_4Hz_tb : std_logic := '0';

begin

clock_devider_inst : clock_devider port map(clock_25MHz_tb, clock_4Hz_tb);
    
clock_process : process
begin
    wait for 20 ns;
    clock_25MHz_tb <= not clock_25MHz_tb;
end process;

end Behavioral;
