library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use work.block_pkg.all;
use IEEE.NUMERIC_STD.ALL;


entity vga is
    Port ( 
        clk         : in std_logic;
        rst         : in std_logic;
        block_colors : in std_logic_vector(308*3-1 downto 0);  -- 308 blokken * 3 bits
        red         : out std_logic_vector(3 downto 0);
        grn         : out std_logic_vector(3 downto 0);
        blu         : out std_logic_vector(3 downto 0);
        hsync       : out std_logic;
        vsync       : out std_logic;
        
        score_input : in std_logic_vector(23 downto 0)
    );
end vga;

architecture Behavioral of vga is
    
    ----------------------------------------------------------------------------
    -- COMPONENTS
    ----------------------------------------------------------------------------  
    -- 1. COMPONENT: Achtergrond ROM
    COMPONENT background
      PORT (
        clka    : IN STD_LOGIC;
        addra   : IN STD_LOGIC_VECTOR(16 DOWNTO 0);
        douta   : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
      );
    END COMPONENT;

    -- 2. COMPONENT: Score ROM
    COMPONENT numbers
      PORT (
        clka    : IN STD_LOGIC;
        addra   : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
        douta   : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
      );
    END COMPONENT;
    
    -- 3. COMPONENT: block ROM
    COMPONENT block_rom 
      PORT (
        clka    : IN STD_LOGIC;
        ena     : IN STD_LOGIC;
        addra   : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        douta   : OUT STD_LOGIC_VECTOR(14 DOWNTO 0)
      );
    END COMPONENT;
    
   ---------------------------------------------------------------------------- 
    -- TYPES ---------------------------------------------------------------------------- 
    -- small color tuple 
    -- index 0-2: main_color (R,G,B), index 3-5: side_color (R,G,B) 
    type color_array is array(5 downto 0) of std_logic_vector(3 downto 0); 
    -- updated fields 
    -- playing field 
    type pixel_color_field is array(0 to 149, 0 to 449) of std_logic_vector(11 downto 0);
    --next block field 
    type pixel_color_next is array(0 to 59, 0 to 29) of std_logic_vector(11 downto 0);
    
    ----------------------------------------------------------------------------
    -- VGA TIMING CONSTANTS
    ----------------------------------------------------------------------------
    constant horizontaldisplay      : integer := 639; 
    constant horizontalfrontporch   : integer := 16; 
    constant horizontalsyncpulse    : integer := 96; 
    constant horizontalbackporch    : integer := 48; 
    
    constant verticaldisplay    : integer := 479; 
    constant verticalfrontporch : integer := 10; 
    constant verticalsyncpulse  : integer := 2; 
    constant verticalbackporch  : integer := 33; 
    
    ----------------------------------------------------------------------------
    -- SIGNALS
    ----------------------------------------------------------------------------
    constant H_ACTIVE_START : integer := horizontalfrontporch + horizontalsyncpulse + horizontalbackporch; -- 160
    constant V_ACTIVE_START : integer := verticalfrontporch + verticalsyncpulse + verticalbackporch;       -- 45

    -- signals
    signal h_pos    : integer      := 0;
    signal v_pos    : integer      := 0;
    signal videoOn  : std_logic    := '0';

    -- background & score signals
    signal bg_rom_addr  : std_logic_vector(16 downto 0);
    signal bg_rom_data  : std_logic_vector(11 downto 0);

    signal score_rom_addr : std_logic_vector(11 downto 0);
    signal score_data     : std_logic_vector(11 downto 0);
    signal score_on       : std_logic := '0'; 
    
    -- score pipeline registers
    signal score_on_reg : std_logic := '0'; 
    signal score_data_reg : std_logic_vector(11 downto 0) := (others => '0');


    -- block ROM signals (and registers for pipeline)
    signal block_rom_addr_req : std_logic_vector(3 downto 0) := (others => '0');  -- address we request this cycle
    signal block_rom_addr_reg : std_logic_vector(3 downto 0) := (others => '0');  -- address actually given to ROM (registered)
    signal block_rom_data     : std_logic_vector(14 downto 0) := (others => '0');  -- direct ROM output port
    signal block_rom_data_reg : std_logic_vector(14 downto 0) := (others => '0');  -- registered ROM output

    -- store dx (column inside block) and request/registered flags
    signal dx_req           : integer range 0 to 14 := 0;
    signal dx_reg           : integer range 0 to 14 := 0;
    signal in_block_req     : std_logic := '0';
    signal in_block_reg     : std_logic := '0';
    signal block_abs_x_req  : integer := 0;
    signal block_abs_y_req  : integer := 0;
    signal block_abs_x_reg  : integer := 0;
    signal block_abs_y_reg  : integer := 0;

    -- color selection
    signal main_color, side_color : color_array;

    -- score settings
    signal active_score_vector : std_logic_vector(23 downto 0);
    signal digit_to_show    : integer := 5; 
    constant SCORE_Y        : integer := 50; 
    constant DIGIT_WIDTH    : integer := 32;
    constant DIGIT_HEIGHT : integer := 32;       
    constant TOTAL_DIGITS   : integer := 6;        
    constant SCORE_START_X  : integer := 26;
        
    constant COLOR_TRANSPARENT : std_logic_vector(11 downto 0) := "000000000000";
    
    type digit_bitmap is array(0 to DIGIT_HEIGHT-1, 0 to DIGIT_WIDTH-1) of std_logic;
    type score_bitmap is array(0 to 9) of digit_bitmap;
    
    signal pixel_field : pixel_color_field := (others => (others => (others=>'0'))); 
    signal pixel_next : pixel_color_next := (others => (others => (others=>'0')));
    
    
    ----------------------------------------------------------------------------
    -- functions 
    ----------------------------------------------------------------------------
    -- function color table (combinational: when 'displaying' changes)
    function color_lookup(idx : std_logic_vector(2 downto 0)) return color_array is
        variable col : color_array;
    begin
        case idx is
            when "000" => col := ("0000","0000","1000",  -- main red, green, blue
                                "0000","0011","1111"); -- side red, green, blue
            when "001" => col := ("0000","0100","1101",
                                  "0000","1001","1111");
            when "010" => col := ("0100","1100","1111",
                                  "0101","1111","1111");
            when "011" => col := ("1101","1111","0000",
                                  "1101","1111","0101");
            when "100" => col := ("1011","0000","1111",
                                  "1010","0101","1111");
            when "101" => col := ("0000","1011","0000",
                                  "0011","1110","0011");
            when "110" => col := ("1111","0000","0000",
                                  "1100","0011","0011");
            when others => col := ("0000","0000","0000",
                                   "0000","0000","0000");
        end case;
        return col;
    end function;
    
    function pos_to_x(p : integer) return integer is 
    begin 
        if p < 300 then 
            return 246 + (p mod 10) * 15; 
        elsif p >= 300 and p < 304 then 
            return 488 + (p mod 10) * 15; 
        else 
            return 488 + ((p - 4) mod 10) * 15; 
        end if; 
    end function; 
        
    function pos_to_y(p : integer) return integer is 
    begin 
        if p < 300 then 
            return 14 + (p / 10) * 15; 
        elsif p >= 300 and p < 304 then 
            return 59; 
        else 
            return 74; 
        end if; 
    end function;

begin

    ----------------------------------------------------------------------------
    -- ROM INSTANCES
    ----------------------------------------------------------------------------
    -- INSTANTIES VAN DE ROMS
    background_rom_inst : background
    PORT MAP 
        (
            clka => clk,
            addra => bg_rom_addr,
            douta => bg_rom_data
        );

    score_rom_inst : numbers
    PORT MAP 
        (
            clka  => clk,
            addra => score_rom_addr,
            douta => score_data
        );
    
    block_rom_inst : block_rom
    PORT MAP 
        (
            clka => clk,
            ena => '1',
            addra => block_rom_addr_reg,
            douta => block_rom_data
        );


    ----------------------------------------------------------------------------
    -- timing (h_pos / v_pos) and sync signals
    ----------------------------------------------------------------------------
    timing : process (clk)
    begin
        if rising_edge(clk) then
            if h_pos < 799 then
                h_pos <= h_pos + 1;
            else
                h_pos <= 0;
                if v_pos < 525 then
                    v_pos <= v_pos + 1;
                else
                    v_pos <= 0;
                end if;
            end if;
            
            -- HSYNC (Logica ongewijzigd)
            if h_pos > 16 and h_pos < 112 then
                hsync <= '0';
            else 
                hsync <= '1';
            end if;
            
            -- VSYNC (Logica ongewijzigd)
            if v_pos > 8 and v_pos < 11 then
                vsync <= '0';
            else
                vsync <= '1';
            end if;
        end if;
    end process;
    
    
    ----------------------------------------------------------------------------
    -- videoOn 
    ----------------------------------------------------------------------------
    video_on : process (clk, rst)
    begin
        if(rst = '1') then
            videoOn <= '0';
        elsif(rising_edge(clk)) then
            -- Video is alleen 'ON' binnen de geactiveerde zone (160 tot 799 horizontaal, 45 tot 524 verticaal)
            if (h_pos >= H_ACTIVE_START and h_pos < H_ACTIVE_START + 640 and
                v_pos >= V_ACTIVE_START and v_pos < V_ACTIVE_START + 480) then
                videoOn <= '1';
            else
                videoOn <= '0';
            end if;
        end if;
    end process;
    
    
    -- ========================================================================
    -- background address calculation 
    -- ========================================================================
    process(h_pos, v_pos)
        variable addr_calc : integer;
        variable h_active : integer; -- Gecorrigeerde x (0 tot 639)
        variable v_active : integer; -- Gecorrigeerde y (0 tot 479)
    begin
        h_active := h_pos - H_ACTIVE_START; 
        v_active := v_pos - V_ACTIVE_START;
        if (h_active >= 0 and h_active < 640) and 
           (v_active >= 0 and v_active < 480) then
            addr_calc := (v_active / 2) * 320 + (h_active / 2);
            bg_rom_addr <= std_logic_vector(to_unsigned(addr_calc, 17));
        else
            bg_rom_addr <= (others => '0');
        end if;
    end process;


    -- ========================================================================
    -- SCORE ADDRESS CALCULATION
    -- ========================================================================
    score : process(h_pos, v_pos, score_input)
        variable x, y         : integer;
        variable rel_x, rel_y : integer;
        variable digit_index  : integer;
        variable current_digit : integer; 
        variable address_int : integer;
    begin
        score_on <= '0';
        score_rom_addr <= (others => '0');
        active_score_vector <= score_input;
    
        x := h_pos - H_ACTIVE_START; 
        y := v_pos - V_ACTIVE_START;

        if (x >= 0 and x < 640) and (y >= 0 and y < 480) then 
            if (y >= SCORE_Y and y < SCORE_Y + 32) then 
                if (x >= SCORE_START_X and x < SCORE_START_X + TOTAL_DIGITS * DIGIT_WIDTH) then

                    score_on <= '1';
                    digit_index := (x - SCORE_START_X) / DIGIT_WIDTH;

                    case digit_index is
                        when 0 => current_digit := to_integer(unsigned(score_input(23 downto 20)));
                        when 1 => current_digit := to_integer(unsigned(score_input(19 downto 16)));
                        when 2 => current_digit := to_integer(unsigned(score_input(15 downto 12)));
                        when 3 => current_digit := to_integer(unsigned(score_input(11 downto 8)));
                        when 4 => current_digit := to_integer(unsigned(score_input(7 downto 4)));
                        when 5 => current_digit := to_integer(unsigned(score_input(3 downto 0)));
                        when others => current_digit := 0;
                    end case;

                    rel_x := (x - SCORE_START_X) mod DIGIT_WIDTH;
                    rel_y := (y - SCORE_Y);

                    address_int := current_digit * 256 + (rel_y / 2) * 16 + (rel_x / 2); 
                    score_rom_addr <= std_logic_vector(to_unsigned(address_int, 12));
                end if;
            end if;
        end if;
    end process;



    --
    --               -----                                    ----- -----                                  ----- -----
    --               |   |                                    |   | |   |                                  |   | |   |
    --               -----                                    ----- -----                                  ----- -----
    --               ----- ----- -----                        ----- -----                            ----- -----
    -- blue (000) :  |   | |   | |   |         yellow (011) : |   | |   |              green (101) : |   | |   |
    --               ----- ----- -----                        ----- -----                            ----- -----
    --
    --
    --                            -----                              ------                          ----- -----
    --                            |   |                              |    |                          |   | |   |
    --                            -----                              ------                          ----- -----
    --                ----- ----- -----                        ----- ----- -----                           ----- -----
    -- orange (001) : |   | |   | |   |         purple (100) : |   | |   | |   |        red (110) :        |   | |   |
    --                ----- ----- -----                        ----- ----- -----                           ----- -----
    --                          
    --
    --
    --
    --                                                 ----- ----- ----- ----- 
    --                              light blue (010) : |   | |   | |   | |   |         
    --                                                 ----- ----- ----- -----
    --
    

    
    ---------------------------------------------------------------------------
    -- DRAW PROCESS
    ---------------------------------------------------------------------------
    draw : process(clk)
        variable h_active, v_active : integer; 
        variable pixel_out          : std_logic_vector(11 downto 0); 
        variable dx_v, dy_v         : integer; 
        variable pos_idx            : integer; 
        variable col                : color_array; 
        variable bit_mask           : std_logic; 
        variable col_idx, row_idx   : integer; 
        variable nx_col, nx_col2    : integer;
    begin
        if rising_edge(clk) then
            -- pipeline registers 
            score_on_reg <= score_on; 
            score_data_reg <= score_data; 
            block_rom_data_reg <= block_rom_data; 
            block_abs_x_reg <= block_abs_x_req; 
            block_abs_y_reg <= block_abs_y_req; 
            dx_reg <= dx_req; 
            in_block_reg <= in_block_req; 
            block_rom_addr_reg <= block_rom_addr_req;
            
            -- default black
            pixel_out := (others=>'0');

            if videoOn = '1' then
                h_active := h_pos - H_ACTIVE_START;
                v_active := v_pos - V_ACTIVE_START;

                --------------------------------------------------------------
                -- 1) BACKGROUND
                --------------------------------------------------------------
                pixel_out := bg_rom_data;
                
                --------------------------------------------------------------
                -- 2) BLOCK FIELD (Blocks 0 t/m 299)
                --------------------------------------------------------------
                if (h_active >= 246 and h_active < 246+10*15) and (v_active >= 14 and v_active < 14+30*15) then
                    col_idx := (h_active - 246)/15;
                    row_idx := (v_active - 14)/15;
                    pos_idx := row_idx*10 + col_idx;
                    dx_v := (h_active - 246) mod 15;
                    dy_v := (v_active - 14) mod 15;

                    block_rom_addr_req <= std_logic_vector(to_unsigned(dy_v,4));
                    dx_req <= dx_v;
                    in_block_req <= '1';
                    -- block_abs_x/y_req zijn niet strikt nodig voor tekenen hier
                    
                    -- De kleur is gebaseerd op de *huidige* pos_idx
                    col := color_lookup(block_colors((pos_idx*3 + 2) downto pos_idx*3));

                    -- Gebruik geregistreerde data van de *vorige* cyclus
                    if in_block_reg='1' then
                        bit_mask := block_rom_data_reg(14-dx_reg);
                        if bit_mask='1' and pos_idx < 300 then -- Zorg dat pos_idx geldig is
                            pixel_out := col(0)&col(1)&col(2);
                        else
                            pixel_out := col(3)&col(4)&col(5);
                        end if;
                    end if;
                end if;
                
                --------------------------------------------------------------
                -- 3) NEXT/HOLD BLOCKS (Blocks 300 t/m 307)
                --------------------------------------------------------------
                -- first row y=64 
                if (h_active >= 496 and h_active < 496+10*15) and (v_active >= 64 and v_active < 64+15) then
                    nx_col := (h_active - 496)/15; 
                    pos_idx := 300 + nx_col;
                
                    if pos_idx >= 300 and pos_idx <= 303 then 
                        dx_v := (h_active - 496) mod 15; 
                        dy_v := (v_active - 64) mod 15; 
                        block_rom_addr_req <= std_logic_vector(to_unsigned(dy_v,4)); 
                        dx_req <= dx_v; 
                        in_block_req <= '1'; 
                        block_abs_x_req <= H_ACTIVE_START + 496 + nx_col*15;
                        block_abs_y_req <= V_ACTIVE_START + 64; 
                        col := color_lookup(block_colors((pos_idx+1)*3-1 downto pos_idx*3));
                        if in_block_reg='1' then 
                            bit_mask := block_rom_data_reg(14-dx_reg); 
                            if bit_mask='1' then 
                                pixel_out := col(0) & col(1) & col(2); 
                            else pixel_out := col(3) & col(4) & col(5); 
                            end if; 
                        end if; 
                    end if; 
                end if;
                
                -- second row y=79 
                if (h_active >= 496 and h_active < 496+10*15) and (v_active >= 79 and v_active < 79+15) then 
                    nx_col2 := (h_active - 496)/15;
                    pos_idx := 304 + nx_col2; 
                    if pos_idx >= 304 and pos_idx <= 307 then 
                        dx_v := (h_active - 496) mod 15; 
                        dy_v := (v_active - 79) mod 15; 
                        block_rom_addr_req <= std_logic_vector(to_unsigned(dy_v,4)); 
                        dx_req <= dx_v; in_block_req <= '1'; 
                        block_abs_x_req <= H_ACTIVE_START + 496 + nx_col2*15; 
                        block_abs_y_req <= V_ACTIVE_START + 79; 
                        col := color_lookup(block_colors((pos_idx+1)*3-1 downto pos_idx*3)); 
                        if in_block_reg='1' then 
                            bit_mask := block_rom_data_reg(14-dx_reg); 
                            if bit_mask='1' then 
                                pixel_out := col(0) & col(1) & col(2); 
                            else pixel_out := col(3) & col(4) & col(5); 
                            end if; 
                        end if; 
                    end if; 
                end if;
                
                --------------------------------------------------------------
                -- 4) SCORE LAYER (highest priority)
                --------------------------------------------------------------
                if score_on_reg = '1' and unsigned(score_data_reg) /= to_unsigned(0, score_data_reg'length) then 
                    pixel_out := score_data_reg; 
                end if;
            end if; 
            -- output RGB 
            red <= pixel_out(11 downto 8); 
            grn <= pixel_out(7 downto 4); 
            blu <= pixel_out(3 downto 0); 
        end if; 
    end process;
end Behavioral;