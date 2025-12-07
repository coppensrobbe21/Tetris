----------------------------------------------------------------------------------
-- This is the test bench for the PseudoRandom Binary Sequence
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

entity PRBS_tb is
--  Port ( );
end PRBS_tb;

architecture Behavioral of PRBS_tb is

    component PRBS
        port (
            clk             : in std_logic;
            reset           : in std_logic;
            next_block_en   : in std_logic;
            random_block    : out std_logic_vector(2 downto 0)
        );
    end component;
    
    signal clk_tb, reset_tb, next_block_en_tb   : std_logic := '0';
    signal random_block_tb                      : std_logic_vector(2 downto 0);

begin

    PRBS_init : PRBS port map(clk_tb, reset_tb, next_block_en_tb, random_block_tb);
    
    clk_process : process
    begin
        while true loop
            clk_tb <= '0';
            wait for 12.5 ms;
            clk_tb <= '1';
            wait for 12.5 ms;
        end loop;
    end process;
    
    data_process : process
    begin
        -- Wacht tot systeem stabiel is
        wait for 100 ms;

        -- Pulse 1: next_block_en zetten NET voor de rising-edge
        next_block_en_tb <= '1';
        wait for 20 ms;    -- rising edge komt op 12.5ms
        next_block_en_tb <= '0';
        wait for 200 ms;

        -- Pulse 2
        next_block_en_tb <= '1';
        wait for 20 ms;
        next_block_en_tb <= '0';
        wait for 200 ms;

        -- Pulse 3
        next_block_en_tb <= '1';
        wait for 20 ms;
        next_block_en_tb <= '0';
        wait for 200 ms;

        -- Pulse 4
        next_block_en_tb <= '1';
        wait for 20 ms;
        next_block_en_tb <= '0';
        wait for 200 ms;
        
        -- Pulse 5
        next_block_en_tb <= '1';
        wait for 20 ms;
        next_block_en_tb <= '0';
        wait for 200 ms;
        
        -- Reset testen 
        -- reset_tb <= '1'; 
        -- wait for 20 ms; 
        -- reset_tb <= '0';
    end process;

end Behavioral;
