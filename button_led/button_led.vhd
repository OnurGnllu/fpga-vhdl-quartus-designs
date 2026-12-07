library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_led is
    Port ( button1   : in STD_LOGIC;
           button2   : in STD_LOGIC;
           button_all: in STD_LOGIC_VECTOR(0 TO 5);
           led1      : out STD_LOGIC;
           led2      : out STD_LOGIC;
           led_all   : out STD_LOGIC_VECTOR(0 TO 5)
         );
end button_led;

architecture Behavioral of button_led is
 --  constant LOGIC_HIGH : std_logic := '1'; -- '1' yerine logic_high yazmak icin
 --  constant LOGIC_LOW  : std_logic := '0';
begin

  --sadece 1 ledi yakmak ya da sondurmek
	--led1     <= '1';
	--led2     <= '0';
	-- aynı anda bircok ledi yakmak
	led_all     <= "010110";
	
    -- Sadece buton1 ve led1 kombinasyonu
   -- led1 <= button1;

    -- Sadece buton2 ve led2 kombinasyonu
    --led2 <= button2;

    -- Bit bit karşılıklı olarak eşleşirler
   -- led_all <= button_all;
end Behavioral;
