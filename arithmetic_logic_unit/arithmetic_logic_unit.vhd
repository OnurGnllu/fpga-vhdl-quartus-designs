library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Proje Amacı 16 Bitlik ALU Yapmak

entity arithmetic_logic_unit is
    generic ( --Katmalı Sistemlerin Tasarımında Portlardan Önce Tanımlama yapmak icin Kullanılır
        N : integer := 16
    );
    Port ( 
        A , B : in 	STD_LOGIC_VECTOR(N-1 downto 0); --:= "1010101010101010";  -- 10101010 
		  operation_type : in STD_LOGIC_VECTOR(3 downto 0);
        C : out 	STD_LOGIC_VECTOR(N-1 downto 0);
		  Carry_bit : out STD_LOGIC;
		  ZeroFlag : out STD_LOGIC
    );
end arithmetic_logic_unit;

architecture Behavioral of arithmetic_logic_unit is
    signal  operation_type_2 	: STD_LOGIC_VECTOR(3 downto 0) :="0010";
	 signal C_out_and ,C_out_or ,C_out_xor ,C_out_nor, C_out_nand, C_out_not, C_shifted_l, C_shifted_r,C_mod_out :  STD_LOGIC_VECTOR(15 downto 0);
	 signal C_rot_l ,C_rot_r  , C_out_sum, C_out_sub, rotated_out , C_multi , C_div, C_ZeroFlag : STD_LOGIC_VECTOR(15 downto 0);
	 signal carry_out, borrow_out : STD_LOGIC;
    
	component and_Gate is
		 Port ( 
				  A_and , B_and 	: in STD_LOGIC_VECTOR(N-1 downto 0);
				  C_and				: out STD_LOGIC_VECTOR(N-1 downto 0)		
				);
	end component and_Gate;
		component or_Gate is
		 Port ( 
				  A_or , B_or 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_or			: out STD_LOGIC_VECTOR(N-1 downto 0)		
				);
	    end component or_Gate;
		component xor_Gate is
		  Port ( 
				  A_xor , B_xor 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_Xor				: out STD_LOGIC_VECTOR(N-1 downto 0)		
				 );
	   end component xor_Gate;
				component xand_Gate is
		  Port ( 
				  A_xand , B_xand : in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_Xor				: out STD_LOGIC_VECTOR(N-1 downto 0)		
				 );
	   end component xand_Gate;
			component nand_Gate is
				 Port ( 
						  A_nand , B_nand 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
						  C_nand			: out STD_LOGIC_VECTOR(N-1 downto 0)		
						);
			end component nand_Gate;
		component nor_Gate is
			 Port ( 
					  A_nor , B_nor 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
					  C_nor			: out STD_LOGIC_VECTOR(N-1 downto 0)		
					);
		end component nor_Gate;
		component not_Gate is
		 Port ( 
				  A_not		: in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_not		: out STD_LOGIC_VECTOR(N-1 downto 0)		
				);
		  end component not_Gate;
		  
		  component nbitRotater is
		  port (
			 input_vector : in std_logic_vector(15 downto 0);
			 output_vector : out std_logic_vector(15 downto 0)
		  );
		end component nbitRotater;
		  component left_right_shifter is
		Port ( 	
        A_shifted       : in STD_LOGIC_VECTOR(N-1 downto 0);
        side_selector   : in  STD_LOGIC;
        C_shifted       : out STD_LOGIC_VECTOR(N-1 downto 0)
			);
		end component left_right_shifter;
		component mod_Calc is
		 Port ( 
			  A_mod : in  STD_LOGIC_VECTOR(N-1 downto 0);
			  B_mod : in  STD_LOGIC_VECTOR(N-1 downto 0);
			  C_mod : out STD_LOGIC_VECTOR(N-1 downto 0)
				);
	end component mod_Calc;
		component nbitAdder is
	  port (
		 x : in std_logic_vector(15 downto 0);
		 y : in std_logic_vector(15 downto 0);
		 c_in : in std_logic;
		 s : out std_logic_vector(15 downto 0);
		 c_out : buffer std_logic -- "out" yerine "buffer" olarak değiştirildi
	  );
	end component nbitAdder;
		component nbitSubtractor is
		  port (
			 A : in std_logic_vector(15 downto 0);
			 B : in std_logic_vector(15 downto 0);
			 BorrowIn : in std_logic;
			 Difference : out std_logic_vector(15 downto 0);
			 BorrowOut : out std_logic
		  );
		end component nbitSubtractor;
			component nbitMultiplexer is
		 Port ( 
				  A_mult , B_mult 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_out			: out STD_LOGIC_VECTOR(N-1 downto 0)		
				);
		end component nbitMultiplexer;
			component nbitDivider is
		 Port ( 
				  A_div , B_div 	: in STD_LOGIC_VECTOR(N-1 downto 0);		
				  C_out			: out STD_LOGIC_VECTOR(N-1 downto 0)		
				);
		end component nbitDivider;		
		


begin          --Component_Maps--
               not_Gate1 : not_Gate port map ( A ,   C_out_not  );
					and_Gate1 : and_Gate port map ( A , B , C_out_and  );
					nand_Gate1 : nand_Gate port map ( A , B , C_out_nand );
					or_Gate1  : or_Gate   port map ( A , B , C_out_or  );
					nor_Gate1 : nor_Gate   port map ( A , B , C_out_nor  );
					xor_Gate1 : xor_Gate   port map ( A , B , C_out_xor );
					left_shifter : left_right_shifter port map ( A , '0' ,C_shifted_l);
					right_shifter : left_right_shifter port map( A , '1' ,C_shifted_r);
					mod_Calc1 : mod_Calc port map ( A , B ,C_mod_out);
					nbitAdder1 : nbitAdder port map (A,B , '0' ,C_out_sum ,carry_out);
					nbitSubtractor1 : nbitSubtractor port map (A,B , '0' ,C_out_sub ,borrow_out);
					nbitRotater1 : nbitRotater port map (A ,rotated_out);
					nbitMultiplexer1  : nbitMultiplexer port map (A ,B , C_multi);
					nbitDivider1 : nbitDivider port map (A , B, C_div);
				
    process (operation_type)
    begin
        if 	  (operation_type = "0000") then -- Zero Operant
            C <= (others => '0'); --tum bitler sıfır
        elsif (operation_type = "0001") then -- Summation
            C <= C_out_sum;
				Carry_bit <= carry_out;
				C_ZeroFlag <= C_out_sum; -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "0010") then -- Substraction
            C <=C_out_sub;
				Carry_bit <=borrow_out;
				C_ZeroFlag <= C_out_sub; -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "0011") then -- Multiplication
		      C <= C_multi;	
				C_ZeroFlag <= C_multi; -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "0100") then -- Division
				C <= C_div;		
				C_ZeroFlag <= C_div;	 -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "0101") then -- AND GATE
				C <= C_out_and;
				C_ZeroFlag <= C_out_and; -- ZeroFlag Kontrolü için tempe atandı
	     elsif (operation_type = "0110") then -- NAND GATE
			   C <= C_out_nand;
			   C_ZeroFlag <= C_out_nand; -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "0111") then -- OR GATE
            C <= C_out_or;
				C_ZeroFlag <=  C_out_or; -- ZeroFlag Kontrolü için tempe atandı
 		  elsif (operation_type = "1000") then -- XOR GATE
				C <= C_out_xor;
			   C_ZeroFlag <=  C_out_xor; -- ZeroFlag Kontrolü için tempe atandı
 		  elsif (operation_type = "1001") then -- NOR GATE
				C <= C_out_nor;
				C_ZeroFlag <=  C_out_nor; -- ZeroFlag Kontrolü için tempe atandı
        elsif (operation_type = "1010") then -- Inverted A
            C <= C_out_not;
				C_ZeroFlag <=  C_out_not; -- ZeroFlag Kontrolü için tempe atandı
		  elsif (operation_type = "1011") then -- nbitrotater
				C <= rotated_out;
				C_ZeroFlag <=  rotated_out;-- ZeroFlag Kontrolü için tempe atandı
		  elsif (operation_type = "1100") then -- shift right logical
				C <= C_shifted_r;
				C_ZeroFlag <= C_shifted_r;-- ZeroFlag Kontrolü için tempe atandı
		  elsif (operation_type = "1101") then -- mod calculator
				C <= C_mod_out;
				C_ZeroFlag <= C_mod_out;-- ZeroFlag Kontrolü için tempe atandı
        end if;
  
        if (C_ZeroFlag = x"0000") then
		      ZeroFlag <= '1';
		  else ZeroFlag <= '0';
		  end if;	
		  
    end process;
end Behavioral;
