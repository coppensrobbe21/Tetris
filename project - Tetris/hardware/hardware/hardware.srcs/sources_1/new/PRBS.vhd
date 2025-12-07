----------------------------------------------------------------------------------
-- This component gives a random blok when asked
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

entity PRBS is
    Port ( 
        clk             : in std_logic;
        reset           : in std_logic;
        next_block_en   : in std_logic;
        random_block    : out std_logic_vector(2 downto 0)
    );
end PRBS;

architecture Behavioral of PRBS is

    component LFSR 
        port(
            clk     : in std_logic;
            reset   : in std_logic;
            enable  : in std_logic;
            data    : out std_logic_vector(7 downto 0)
        );
    end component;
    
    signal lfsr_data : std_logic_vector(7 downto 0);
    signal block_val : std_logic_vector(2 downto 0);

begin

    LFSR_init : LFSR port map(clk, reset, next_block_en, lfsr_data);
    
    process(clk)
        variable temp : integer;
    begin
        if rising_edge(clk) then
            if next_block_en = '1' then
                temp := to_integer(unsigned(lfsr_data)) mod 7;
                block_val <= std_logic_vector(to_unsigned(temp, 3));
            end if;
        end if;
    end process;

    random_block <= block_val;

end Behavioral;
