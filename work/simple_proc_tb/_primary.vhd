library verilog;
use verilog.vl_types.all;
entity simple_proc_tb is
    generic(
        MV              : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi0);
        MVI             : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi1);
        ADD             : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi0);
        SUB             : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi1);
        R0              : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi0);
        R1              : vl_logic_vector(0 to 2) := (Hi0, Hi0, Hi1);
        R2              : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi0);
        R3              : vl_logic_vector(0 to 2) := (Hi0, Hi1, Hi1);
        R4              : vl_logic_vector(0 to 2) := (Hi1, Hi0, Hi0);
        R5              : vl_logic_vector(0 to 2) := (Hi1, Hi0, Hi1);
        R6              : vl_logic_vector(0 to 2) := (Hi1, Hi1, Hi0);
        R7              : vl_logic_vector(0 to 2) := (Hi1, Hi1, Hi1)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of MV : constant is 1;
    attribute mti_svvh_generic_type of MVI : constant is 1;
    attribute mti_svvh_generic_type of ADD : constant is 1;
    attribute mti_svvh_generic_type of SUB : constant is 1;
    attribute mti_svvh_generic_type of R0 : constant is 1;
    attribute mti_svvh_generic_type of R1 : constant is 1;
    attribute mti_svvh_generic_type of R2 : constant is 1;
    attribute mti_svvh_generic_type of R3 : constant is 1;
    attribute mti_svvh_generic_type of R4 : constant is 1;
    attribute mti_svvh_generic_type of R5 : constant is 1;
    attribute mti_svvh_generic_type of R6 : constant is 1;
    attribute mti_svvh_generic_type of R7 : constant is 1;
end simple_proc_tb;
