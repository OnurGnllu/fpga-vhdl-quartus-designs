library verilog;
use verilog.vl_types.all;
entity button_led is
    port(
        button1         : in     vl_logic;
        button2         : in     vl_logic;
        button_all      : in     vl_logic_vector(0 to 5);
        led1            : out    vl_logic;
        led2            : out    vl_logic;
        led_all         : out    vl_logic_vector(0 to 5)
    );
end button_led;
