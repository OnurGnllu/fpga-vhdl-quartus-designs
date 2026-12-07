library verilog;
use verilog.vl_types.all;
entity logic_gates_vlg_sample_tst is
    port(
        A_input         : in     vl_logic;
        B_input         : in     vl_logic;
        button_and      : in     vl_logic;
        button_nor      : in     vl_logic;
        button_or       : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end logic_gates_vlg_sample_tst;
