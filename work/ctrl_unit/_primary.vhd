library verilog;
use verilog.vl_types.all;
entity ctrl_unit is
    generic(
        T0              : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        T1              : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        T2              : vl_logic_vector(0 to 1) := (Hi1, Hi0);
        T3              : vl_logic_vector(0 to 1) := (Hi1, Hi1);
        mv              : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi0);
        mvi             : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi1);
        add             : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi0);
        sub             : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi1)
    );
    port(
        run             : in     vl_logic;
        clk             : in     vl_logic;
        rstn            : in     vl_logic;
        IR              : in     vl_logic_vector(8 downto 0);
        Rin             : out    vl_logic_vector(7 downto 0);
        Rout            : out    vl_logic_vector(7 downto 0);
        Dinout          : out    vl_logic;
        Gout            : out    vl_logic;
        IRin            : out    vl_logic;
        Ain             : out    vl_logic;
        Gin             : out    vl_logic;
        AddSub          : out    vl_logic;
        done            : out    vl_logic;
        Tstep_Q         : out    vl_logic_vector(1 downto 0)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of T0 : constant is 1;
    attribute mti_svvh_generic_type of T1 : constant is 1;
    attribute mti_svvh_generic_type of T2 : constant is 1;
    attribute mti_svvh_generic_type of T3 : constant is 1;
    attribute mti_svvh_generic_type of mv : constant is 1;
    attribute mti_svvh_generic_type of mvi : constant is 1;
    attribute mti_svvh_generic_type of add : constant is 1;
    attribute mti_svvh_generic_type of sub : constant is 1;
end ctrl_unit;
