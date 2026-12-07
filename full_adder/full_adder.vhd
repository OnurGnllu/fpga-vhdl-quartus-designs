library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Proje Amacı A ve B girislerini butonlara göre and,or,nor gibi kapılarla lojik islemlere sokmak...
entity full_adder is
    Port ( 
        A_input       : in STD_LOGIC;
        B_input       : in STD_LOGIC;
		  C_input       : in STD_LOGIC;
        Sum_output    : out STD_LOGIC;
        Carry_output  : out STD_LOGIC
          );
end full_adder;

architecture Behavioral of full_adder is

  signal sum1,sum2,carry1,carry2 : STD_LOGIC;

    component half_adder is
        Port ( 
            A_input1      : in STD_LOGIC;
            B_input1      : in STD_LOGIC;
            Sum_output1   : out STD_LOGIC;
            Carry_output1 : out STD_LOGIC
    end component;

             );
begin

    half1 : half_adder port map (
        A_input1       => A_input,
        B_input1       => B_input,
        Sum_output1    => sum1,
        Carry_output1  => carry1
    );
    
	 half2 : half_adder port map (
        A_input1       => sum1,
        B_input1       => C_input,
        Sum_output1    => carry2,
        Carry_output1  => sum2
    );

Carry_output <= carry1 or carry2 ;
Sum_output   <= sum2;

end Behavioral;
