library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mod_Calc is
    generic (
        N : integer := 16
    );
    Port ( 
        A_mod : in  STD_LOGIC_VECTOR(N-1 downto 0);
        B_mod : in  STD_LOGIC_VECTOR(N-1 downto 0);
        C_mod : out STD_LOGIC_VECTOR(N-1 downto 0)
    );
end mod_Calc;

architecture Behavioral of mod_Calc is
begin
    process (A_mod, B_mod)
    begin
        if (unsigned(B_mod) /= 0) then
            C_mod <= STD_LOGIC_VECTOR(unsigned(A_mod) mod unsigned(B_mod));
        else
            -- B_mod sıfıra eşitse, tanımsız durumu kontrol et
            -- isteğe bağlı olarak başka bir değer atayabilirsiniz.
            C_mod <= (others => 'U'); -- 'U' durumu tanımsızı temsil eder
        end if;
    end process;
end Behavioral;
