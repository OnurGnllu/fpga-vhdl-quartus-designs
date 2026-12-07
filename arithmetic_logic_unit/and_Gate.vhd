library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity and_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
	        A_and , B_and 	: in STD_LOGIC_VECTOR(N-1 downto 0);
           C_and				: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end and_Gate;

architecture Behavioral of and_Gate is
begin

	  C_and 	<= A_and and B_and;
  


end Behavioral;
