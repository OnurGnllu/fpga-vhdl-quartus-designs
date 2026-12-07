library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity xor_Gate is
generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
);
    Port ( 
			  A_xor , B_xor 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
           C_Xor			: out STD_LOGIC_VECTOR(N-1 downto 0)		
         );
end xor_Gate;

architecture Behavioral of xor_Gate is
begin

	  C_xor 	<= A_xor xor B_xor;
  


end Behavioral;
