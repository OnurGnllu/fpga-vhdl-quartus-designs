library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity nbitDivider is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_div , B_div	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_out			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end nbitDivider;

architecture Behavioral of nbitDivider is
begin
    
	  C_out <= STD_LOGIC_VECTOR(to_unsigned((to_integer(unsigned( A_div)) / to_integer(unsigned(B_div))),16)) ;	
  


end Behavioral;
