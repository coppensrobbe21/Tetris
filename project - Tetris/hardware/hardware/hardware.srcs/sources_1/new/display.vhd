----------------------------------------------------------------------------------
-- VGA Controller 640x480 @ 60Hz
-- Pixel clock: 25 MHz
-- Output bus "VGA" = {HS, VS, R(3), G(3), B(3), unused(3)}
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity display is
    Port ( 
        test : in std_logic;                             -- system clock (50 MHz)
        VGA  : out std_logic_vector(13 downto 0)         -- VGA bus
    );
end display;

architecture Behavioral of display is

    --------------------------------------------------------------------------
    -- VGA timing constants (640x480 @ 60Hz)
    --------------------------------------------------------------------------
    constant H_VISIBLE   : integer := 640;
    constant H_FRONT     : integer := 16;
    constant H_SYNC      : integer := 96;
    constant H_BACK      : integer := 48;
    constant H_TOTAL     : integer := 800;

    constant V_VISIBLE   : integer := 480;
    constant V_FRONT     : integer := 10;
    constant V_SYNC      : integer := 2;
    constant V_BACK      : integer := 33;
    constant V_TOTAL     : integer := 525;

    --------------------------------------------------------------------------
    -- Internal signals
    --------------------------------------------------------------------------
    signal pix_clk  : std_logic := '0';
    signal h_count  : integer range 0 to H_TOTAL-1 := 0;
    signal v_count  : integer range 0 to V_TOTAL-1 := 0;
    signal visible_area : std_logic;

    -- RGB output signals
    signal R : std_logic_vector(2 downto 0) := (others => '0');
    signal G : std_logic_vector(2 downto 0) := (others => '0');
    signal B : std_logic_vector(2 downto 0) := (others => '0');

    signal HS, VS : std_logic;

begin

    --------------------------------------------------------------------------
    -- Pixel clock: from 50 MHz to 25 MHz by simple toggle
    --------------------------------------------------------------------------
    process(test)
    begin
        if rising_edge(test) then
            pix_clk <= not pix_clk;
        end if;
    end process;

    --------------------------------------------------------------------------
    -- Horizontal + Vertical VGA counters
    --------------------------------------------------------------------------
    process(pix_clk)
    begin
        if rising_edge(pix_clk) then

            -- Horizontal counter
            if h_count = H_TOTAL-1 then
                h_count <= 0;

                -- Vertical counter
                if v_count = V_TOTAL-1 then
                    v_count <= 0;
                else
                    v_count <= v_count + 1;
                end if;

            else
                h_count <= h_count + 1;
            end if;

        end if;
    end process;

    --------------------------------------------------------------------------
    -- Generate sync signals
    --------------------------------------------------------------------------
    HS <= '0' when (h_count >= H_VISIBLE + H_FRONT and 
                    h_count <  H_VISIBLE + H_FRONT + H_SYNC)
          else '1';

    VS <= '0' when (v_count >= V_VISIBLE + V_FRONT and
                    v_count <  V_VISIBLE + V_FRONT + V_SYNC)
          else '1';

    --------------------------------------------------------------------------
    -- Are we inside the visible area?
    --------------------------------------------------------------------------
    visible_area <= '1' when (h_count < H_VISIBLE and v_count < V_VISIBLE)
                    else '0';

    --------------------------------------------------------------------------
    -- Simple test pattern (kleurbalken)
    --------------------------------------------------------------------------
    process(pix_clk)
    begin
        if rising_edge(pix_clk) then
            if visible_area = '1' then

                -- 3 gekleurde verticale vlakken
                if h_count < 213 then          -- links
                    R <= "111"; G <= "000"; B <= "000";   -- rood
                elsif h_count < 426 then       -- midden
                    R <= "000"; G <= "111"; B <= "000";   -- groen
                else                           -- rechts
                    R <= "000"; G <= "000"; B <= "111";   -- blauw
                end if;

            else
                R <= "000"; G <= "000"; B <= "000";   -- zwart buiten beeld
            end if;
        end if;
    end process;

    --------------------------------------------------------------------------
    -- Pack into VGA bus
    --------------------------------------------------------------------------
    VGA <= HS & VS &            -- 2 bits
           R & G & B &          -- 9 bits
           "000";               -- 3 unused bits

end Behavioral;
