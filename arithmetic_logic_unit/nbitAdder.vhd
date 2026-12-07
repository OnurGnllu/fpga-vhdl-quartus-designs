library ieee;
use ieee.std_logic_1164.all;

entity nbitAdder is
  port (
    x : in std_logic_vector(15 downto 0);
    y : in std_logic_vector(15 downto 0);
    c_in : in std_logic;
    s : out std_logic_vector(15 downto 0);
    c_out : out std_logic
  );
end nbitAdder;

architecture Behavioral of nbitAdder is
begin
  -- 16 bitlik toplama işlemini gerçekleştiren alt devre
  process (x, y, c_in)
    variable carry : std_logic := c_in;
  begin
      --C <= STD_LOGIC_VECTOR(unsigned(A) + unsigned(B));
    for i in 0 to 14 loop
      s(i) <= x(i) xor y(i) xor carry;
      carry := (x(i) and y(i)) or (y(i) and carry) or (x(i) and carry);
    end loop;
    
    -- En sağdaki bit için özel durum kontrolü
    s(15) <= x(15) xor y(15) xor carry;
    c_out <= (x(15) and y(15)) or (y(15) and carry) or (x(15) and carry);

  end process;
end Behavioral;
