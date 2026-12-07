library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity or_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_or , B_or 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_or			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end or_Gate;

architecture Behavioral of or_Gate is
begin

	  C_or 	<= A_or or B_or;
  


end Behavioral;
