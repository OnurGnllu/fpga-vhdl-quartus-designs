library verilog;
use verilog.vl_types.all;
entity arithmetic_logic_unit_vlg_check_tst is
    port(
        C               : in     vl_logic_vector(15 downto 0);
        Carry_bit       : in     vl_logic;
        ZeroFlag        : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end arithmetic_logic_unit_vlg_check_tst;
