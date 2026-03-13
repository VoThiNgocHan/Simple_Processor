library verilog;
use verilog.vl_types.all;
entity regn is
    generic(
        n               : integer := 16
    );
    port(
        clk             : in     vl_logic;
        en              : in     vl_logic;
        rstn            : in     vl_logic;
        D               : in     vl_logic_vector;
        Q               : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of n : constant is 1;
end regn;
