LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY ASU IS
PORT (
    X        : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
    Y        : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
    Cin      : IN  STD_LOGIC;

    S        : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    Cout     : OUT STD_LOGIC;
    Overflow : OUT STD_LOGIC;
    Sign     : OUT STD_LOGIC
);
END ASU;

ARCHITECTURE Behavior OF ASU IS
    SIGNAL Sum     : STD_LOGIC_VECTOR(4 DOWNTO 0);
    SIGNAL YxorCin : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN


    YxorCin <= Y XOR (3 DOWNTO 0 => Cin);

    Sum <= ('0' & X) + ('0' & YxorCin) + ("0000" & Cin);

    S        <= Sum(3 DOWNTO 0);
    Cout     <= Sum(4);
    Overflow <= Sum(4) XOR X(3) XOR YxorCin(3) XOR Sum(3);	
	 Sign <= Sum(3) WHEN Cin = '1' ELSE '0';


END Behavior;