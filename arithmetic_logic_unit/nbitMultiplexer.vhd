library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity nbitMultiplexer is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_mult , B_mult 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_out			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end nbitMultiplexer;

architecture Behavioral of nbitMultiplexer is
begin

	  C_out <= STD_LOGIC_VECTOR(to_unsigned((to_integer(unsigned( A_mult)) * to_integer(unsigned(B_mult))),16)) ;	
  


end Behavioral;
