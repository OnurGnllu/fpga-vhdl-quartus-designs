library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity half_adder is
    Port ( 
	        A_input   	: in STD_LOGIC;
           B_input   	: in STD_LOGIC;
			  Sum_output   : out STD_LOGIC;
           Carry_output	: out STD_LOGIC		
         );
end half_adder;

architecture Behavioral of half_adder is
begin

--Half Adder Sum 	= A xor B 
--Carry 				= A and B
     Sum_output 		<= A_input xor B_input;
	  Carry_output 	<= A_input and B_input;
  


end Behavioral;
