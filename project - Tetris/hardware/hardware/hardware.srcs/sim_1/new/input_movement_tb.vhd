----------------------------------------------------------------------------------
-- 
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

entity input_movement_tb is
--  Port ( );
end input_movement_tb;

architecture Behavioral of input_movement_tb is

    component input_movement 
        port(
            left       : in std_logic;
            right      : in std_logic;
            fast_down  : in std_logic;
            full_down  : in std_logic;
            clk        : in std_logic;
            direction  : out std_logic_vector(3 downto 0)
        );
    end component;
    
    signal left_tb, right_tb, fast_down_tb, full_down_tb, clk_tb    : std_logic := '0';
    signal direction_tb                                             : std_logic_vector(3 downto 0);

begin

    input_movement_inst : input_movement port map(left_tb, right_tb, fast_down_tb, full_down_tb, clk_tb, direction_tb);
    
    process_clk : process
    begin
        wait for 12.5 ms;
        clk_tb <= '1';
        wait for 12.5 ms;
        clk_tb <= '0';
    end process;
    
    process_input : process
    begin
        -- testing left
        wait for 10 ms;
        left_tb <= '1';
        wait for 30 ms;
        left_tb <= '0';
        wait for 1 sec;
        
        -- testing right
        wait for 10 ms;
        right_tb <= '1';
        wait for 30 ms;
        right_tb <= '0';
        wait for 1 sec;
        
        -- testing fast down
        wait for 10 ms;
        fast_down_tb <= '1';
        wait for 30 ms;
        fast_down_tb <= '0';
        wait for 1 sec;
        
        -- testing full down
        wait for 10 ms;
        full_down_tb <= '1';
        wait for 30 ms;
        full_down_tb <= '0';
        wait for 1 sec;
        
        -- testing multiple inputs
        wait for 10 ms;
        left_tb <= '1';
        full_down_tb <= '1';
        wait for 30 ms;
        left_tb <= '0';
        full_down_tb <= '0';
        wait for 1 sec;
        
        wait for 10 ms;
        right_tb <= '1';
        fast_down_tb <= '1';
        wait for 30 ms;
        right_tb <= '0';
        fast_down_tb <= '0';
        wait for 1 sec;
        
    end process;

end Behavioral;
