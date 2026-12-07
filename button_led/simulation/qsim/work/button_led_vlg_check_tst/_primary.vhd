library verilog;
use verilog.vl_types.all;
entity button_led_vlg_check_tst is
    port(
        led1            : in     vl_logic;
        led2            : in     vl_logic;
        led_all         : in     vl_logic_vector(0 to 5);
        sampler_rx      : in     vl_logic
    );
end button_led_vlg_check_tst;
