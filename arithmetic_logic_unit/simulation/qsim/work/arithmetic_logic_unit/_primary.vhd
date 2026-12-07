library verilog;
use verilog.vl_types.all;
entity arithmetic_logic_unit is
    port(
        A               : in     vl_logic_vector(15 downto 0);
        B               : in     vl_logic_vector(15 downto 0);
        operation_type  : in     vl_logic_vector(3 downto 0);
        C               : out    vl_logic_vector(15 downto 0);
        Carry_bit       : out    vl_logic;
        ZeroFlag        : out    vl_logic
    );
end arithmetic_logic_unit;
