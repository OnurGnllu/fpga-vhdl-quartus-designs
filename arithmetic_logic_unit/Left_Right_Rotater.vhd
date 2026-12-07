library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity LeftRightRotater is
    generic (
        N : integer := 16  -- 16 bitlik bir vektör
    );
    Port (
        A_rot   : in  STD_LOGIC_VECTOR(N-1 downto 0);
        Rotate  : in  STD_LOGIC;
        C_rot   : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end LeftRightRotater;

architecture Behavioral of LeftRightRotater is
begin
 
end Behavioral;
