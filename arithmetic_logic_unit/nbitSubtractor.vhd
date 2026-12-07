library ieee;
use ieee.std_logic_1164.all;

entity nbitSubtractor is
  port (
    A : in std_logic_vector(15 downto 0);
    B : in std_logic_vector(15 downto 0);
    BorrowIn : in std_logic;
    Difference : out std_logic_vector(15 downto 0);
    BorrowOut : out std_logic
  );
end nbitSubtractor;

architecture Behavioral of nbitSubtractor is
begin
-- C <= STD_LOGIC_VECTOR(unsigned(A) - unsigned(B));
  process (A, B, BorrowIn)
    variable borrow : std_logic := BorrowIn;
  begin
    for i in 0 to 15 loop
      Difference(i) <= A(i) xor B(i) xor borrow;
      borrow := (not A(i) and B(i)) or ((not A(i) and borrow) or (B(i) and borrow));
    end loop;

    -- Taşıma durumunu BorrowOut sinyaline ata
    BorrowOut <= borrow;
  end process;
end Behavioral;
