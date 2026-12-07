library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity not_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_not		: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_not		: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end not_Gate;

architecture Behavioral of not_Gate is
begin

	  C_not 	<= not A_not;
  


end Behavioral;
