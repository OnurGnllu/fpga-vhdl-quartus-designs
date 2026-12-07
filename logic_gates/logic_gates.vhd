library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity logic_gates is
    Port ( 
	        A_input   	: in STD_LOGIC;
           B_input   	: in STD_LOGIC;
           C_output		: out STD_LOGIC;
           button_and   : in STD_LOGIC;
			  button_or   	: in STD_LOGIC;
			  button_nor   : in STD_LOGIC
         );
end logic_gates;

architecture Behavioral of logic_gates is
begin
     
 logic_comparator: process(button_and , button_nor , button_or)
  begin 
   ---if (button_and = '1' and button_or = '0' and button_nor = '0') 
		if (button_and = '1')     then --eger and butonuna basilirsa and islemi
			 C_output <= A_input and B_input;
			 
		elsif (button_or = '1') then   --eger or butonuna basilirsa or islemi
			 C_output <= A_input or B_input;

		elsif (button_nor = '1') then
			 C_output <= A_input nor B_input; --eger nor butonuna basilirsa nor islemi
		else
			 C_output <= '0';  --aksi durumda 0 olsun
			 
		end if;


  end process logic_comparator;


end Behavioral;
