----------------------------------------------------------------------------------
-- This is the test bench for the Lineair Fase Shift Register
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

entity LFSR_tb is
--  Port ( );
end LFSR_tb;

architecture Behavioral of LFSR_tb is

    component LFSR
        port(
            clk     : in std_logic;
            reset   : in std_logic;
            enable  : in std_logic;
            data    : out std_logic_vector(7 downto 0)
        );
    end component;
    
    signal clk_tb, reset_tb, enable_tb  : std_logic := '0';
    signal data_tb                      : std_logic_vector(7 downto 0);

begin

    LFSR_init : LFSR port map(clk_tb, reset_tb, enable_tb, data_tb);
    
    clk_process : process
    begin
        while true loop
            clk_tb <= '0';
            wait for 12.5 ms;
            clk_tb <= '1';
            wait for 12.5 ms;
        end loop;
    end process;
    
    stim_process : process
    begin
        -- start met reset
        reset_tb <= '1';
        enable_tb <= '0';
        wait for 50 ms;
        reset_tb <= '0';

        -- pulse enable een paar keer
        wait for 50 ms;
        enable_tb <= '1';
        wait for 25 ms;
        enable_tb <= '0';

        wait for 100 ms;
        enable_tb <= '1';
        wait for 25 ms;
        enable_tb <= '0';

        wait for 200 ms;
        -- nog een reset tussendoor
        reset_tb <= '1';
        wait for 25 ms;
        reset_tb <= '0';

        -- nog wat enable pulses
        wait for 50 ms;
        enable_tb <= '1';
        wait for 25 ms;
        enable_tb <= '0';

    end process;
    

end Behavioral;
