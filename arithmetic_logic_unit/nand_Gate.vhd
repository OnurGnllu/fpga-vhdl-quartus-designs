library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity nand_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_nand , B_nand 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_nand			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end nand_Gate;

architecture Behavioral of nand_Gate is
begin

	  C_nand 	<= A_nand nand B_nand;
  


end Behavioral;
