----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2025 01:52:14 PM
-- Design Name: 
-- Module Name: movement - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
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

entity movement is
    Port (
        left : in std_logic;
        right : in std_logic;
        fast_down : in std_logic;
        full_down : in std_logic;
        rotate : in std_logic
    );
end movement;

architecture Behavioral of movement is

    -- basic movement for left, right and down
    component input_movement 
        port(
            left : in std_logic;
            right : in std_logic;
            fast_down : in std_logic;
            full_down : in std_logic
        );
    end component;
    
    -- rotation of the used block
    component rotation 
        port(
            rotate : in std_logic
        );
    end component;
    
    signal counter : integer := 0;
    signal speed : std_logic_vector(4 downto 0);
    
begin

    -- linking components
    -- basic movement
    input_movement_inst : input_movement port map(left, right, fast_down, full_down);
    
    -- rotation
    rotation_inst : rotation port map(rotate);
    
    
    -- working block movement

end Behavioral;
