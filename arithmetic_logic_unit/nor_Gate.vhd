library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity nor_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_nor , B_nor 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_nor			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end nor_Gate;

architecture Behavioral of nor_Gate is
begin

	  C_nor 	<= A_nor nor B_nor;
  


end Behavioral;
