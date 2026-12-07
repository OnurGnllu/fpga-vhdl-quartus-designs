library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity half_adder is
    Port ( 
	        A_input1   		: in STD_LOGIC;
           B_input1   		: in STD_LOGIC;
			  Sum_output1   	: out STD_LOGIC;
           Carry_output1	: out STD_LOGIC		
         );
end half_adder;

architecture Behavioral of half_adder is
begin

--Half Adder Sum 	= A xor B 
--Carry 		= A and B
     Sum_output1 		<= A_input1 xor B_input1;
	  Carry_output1 	<= A_input1 and B_input1;
  


end Behavioral;
