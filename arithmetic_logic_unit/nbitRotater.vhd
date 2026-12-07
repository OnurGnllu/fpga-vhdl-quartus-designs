library ieee;
use ieee.std_logic_1164.all;

entity nbitRotater is
  port (
    input_vector : in std_logic_vector(15 downto 0);
    output_vector : out std_logic_vector(15 downto 0)
  );
end nbitRotater;

architecture Behavioral of nbitRotater is
begin
  process (input_vector)
  begin
    -- Giriş vektöründeki bitleri tersine çevir
    for i in 0 to 15 loop
      output_vector(i) <= input_vector(15 - i);
    end loop;
  end process;
end Behavioral;
