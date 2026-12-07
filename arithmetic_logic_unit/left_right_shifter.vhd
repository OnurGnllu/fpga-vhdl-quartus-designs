library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity left_right_shifter is
    generic (
        N : integer := 16
    );
    Port (     
        A_shifted       : in STD_LOGIC_VECTOR(N-1 downto 0);
        side_selector   : in  STD_LOGIC ;  -- Varsayılan değeri '0' olarak atandı.
        C_shifted       : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end left_right_shifter;

architecture Behavioral of left_right_shifter is
begin
    process (side_selector)
    begin
        if 		(side_selector = '0') then -- shift left logical
            C_shifted <= STD_LOGIC_VECTOR(shift_left(unsigned(A_shifted), 1));
        elsif (side_selector = '1') then -- shift right logical
           C_shifted <= STD_LOGIC_VECTOR(shift_right(unsigned(A_shifted), 1));
		else
		null;
        end if;
    end process;
end Behavioral;
