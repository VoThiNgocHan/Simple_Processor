library verilog;
use verilog.vl_types.all;
entity proc is
    port(
        clk             : in     vl_logic;
        run             : in     vl_logic;
        rstn            : in     vl_logic;
        Din             : in     vl_logic_vector(15 downto 0);
        done            : out    vl_logic;
        bus_wires       : out    vl_logic_vector(15 downto 0);
        out_R0          : out    vl_logic_vector(15 downto 0);
        out_R1          : out    vl_logic_vector(15 downto 0);
        out_R2          : out    vl_logic_vector(15 downto 0);
        out_R3          : out    vl_logic_vector(15 downto 0);
        out_R4          : out    vl_logic_vector(15 downto 0);
        out_R5          : out    vl_logic_vector(15 downto 0);
        out_R6          : out    vl_logic_vector(15 downto 0);
        out_R7          : out    vl_logic_vector(15 downto 0)
    );
end proc;
