LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY sseg IS
PORT (
    bcd     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
    neg     : IN  STD_LOGIC;
    leds    : OUT STD_LOGIC_VECTOR(6 DOWNTO 0); -- 7 segments
    ledsign : OUT STD_LOGIC_VECTOR(6 DOWNTO 0) -- single bit for negative sign
);
END sseg;

ARCHITECTURE Behavior OF sseg IS
BEGIN
PROCESS (bcd, neg)
BEGIN
    -- Negative sign: 1 = show minus, 0 = no minus
	 

    -- Default all segments off


    IF neg = '1' THEN
        -- Show negative number: only 0–9 valid
		  ledsign(6 DOWNTO 0) <= "1111110";
    ELSE
		  ledsign(6 DOWNTO 0) <= "1111111";
		  END IF;
        CASE bcd IS
            WHEN "0000" => leds(6 DOWNTO 0) <= "0000001"; -- 0
            WHEN "0001" => leds(6 DOWNTO 0) <= "1001111"; -- 1
            WHEN "0010" => leds(6 DOWNTO 0) <= "0010010"; -- 2
            WHEN "0011" => leds(6 DOWNTO 0) <= "0000110"; -- 3
            WHEN "0100" => leds(6 DOWNTO 0) <= "1001100"; -- 4
            WHEN "0101" => leds(6 DOWNTO 0) <= "0100100"; -- 5
            WHEN "0110" => leds(6 DOWNTO 0) <= "0100000"; -- 6
            WHEN "0111" => leds(6 DOWNTO 0) <= "0001111"; -- 7
            WHEN "1000" => leds(6 DOWNTO 0) <= "0000000"; -- 8
            WHEN "1001" => leds(6 DOWNTO 0) <= "0001100"; -- 9
            WHEN "1010" => leds(6 DOWNTO 0) <= "0001000"; -- A
            WHEN "1011" => leds(6 DOWNTO 0) <= "1100000"; -- b
            WHEN "1100" => leds(6 DOWNTO 0) <= "0110001"; -- C
            WHEN "1101" => leds(6 DOWNTO 0) <= "1000010"; -- d
            WHEN "1110" => leds(6 DOWNTO 0) <= "0110000"; -- E
            WHEN "1111" => leds(6 DOWNTO 0) <= "0111000"; -- F
            WHEN OTHERS => leds(6 DOWNTO 0) <= "1111111"; -- blank       
				END CASE;

    
END PROCESS;

END Behavior;
