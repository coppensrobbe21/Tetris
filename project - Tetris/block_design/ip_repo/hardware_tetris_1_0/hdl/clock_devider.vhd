----------------------------------------------------------------------------------
-- This component slows down the general clock down to the game speed clock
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

entity clock_devider is
    Port ( clock_25MHz  : in STD_LOGIC;
           clock_4Hz    : out STD_LOGIC);
end clock_devider;

architecture Behavioral of clock_devider is

    signal count    : integer := 0;
    signal aid      : std_logic := '0';

begin

process(clock_25MHz)
begin
    if rising_edge(clock_25MHz) then
        if count < 3124999 then
            count <= count + 1;
        else
            count <= 0;
            aid <= not aid;
        end if;
    end if;
end process;

clock_4Hz <= aid;

end Behavioral;
