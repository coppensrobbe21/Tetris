----------------------------------------------------------------------------------
-- this component is a pseudo-random generator
----------------------------------------------------------------------------------



library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity LFSR is
    Port ( 
        clk     : in std_logic;
        reset   : in std_logic;
        enable  : in std_logic;
        data    : out std_logic_vector(7 downto 0)
    );
end LFSR;

architecture Behavioral of LFSR is

    signal reg      : std_logic_vector(7 downto 0) := "10101101";
    signal feedback : std_logic;

begin

    feedback <= reg(7) xor reg(5) xor reg(4) xor reg(3);
    
    process(clk, reset)
    begin
        if reset = '1' then
            reg <= "10101101";
        elsif rising_edge(clk) then
            if enable = '1' then
                reg <= reg(6 downto 0) & feedback;
            end if;
        end if;
    end process;
    
    data <= reg;

end Behavioral;
