library verilog;
use verilog.vl_types.all;
entity button_led_vlg_sample_tst is
    port(
        button1         : in     vl_logic;
        button2         : in     vl_logic;
        button_all      : in     vl_logic_vector(0 to 5);
        sampler_tx      : out    vl_logic
    );
end button_led_vlg_sample_tst;
