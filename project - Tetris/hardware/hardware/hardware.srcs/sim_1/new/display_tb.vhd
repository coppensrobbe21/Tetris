library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity display_tb is
end display_tb;

architecture Behavioral of display_tb is

    signal clk50 : std_logic := '0';
    signal VGA   : std_logic_vector(13 downto 0);

    component display
        Port ( 
            test : in std_logic;
            VGA  : out std_logic_vector(13 downto 0)
        );
    end component;

begin

    UUT: display port map(
        test => clk50,
        VGA  => VGA
    );

    -- 50 MHz clock = 20 ns periode
    clk_process : process
    begin
        while true loop
            clk50 <= '0';
            wait for 10 ns;
            clk50 <= '1';
            wait for 10 ns;
        end loop;
    end process;

end Behavioral;
