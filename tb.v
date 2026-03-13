module simple_proc_tb;
    reg clk, run, rstn;
    reg [15:0] Din;
    wire done;
    wire [15:0] bus_wires;
    wire [15:0] r0, r1, r2, r3, r4, r5, r6, r7;

    parameter MV = 3'b000, MVI = 3'b001, ADD = 3'b010, SUB = 3'b011;
    parameter R0 = 3'd0, R1 = 3'd1, R2 = 3'd2,
              R3 = 3'd3, R4 = 3'd4, R5 = 3'd5,
              R6 = 3'd6, R7 = 3'd7;

    proc dut (clk, run, rstn, Din, done, bus_wires,
                r0, r1, r2, r3, r4, r5, r6, r7);

    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end
   

   initial begin
        run = 0; rstn = 0; Din = 0;
        #20
        rstn = 1;
        run = 1;
        Din = 16'h040;
        #20
        run = 0; 
        Din = 16'h005;
        #20 
        run = 1; 
        Din = 16'h008;  
        #20;
        run = 0;
        #20
        run = 1;
        Din = 16'h081;
        #20
        run = 0;
        #60
        run = 1;
        Din = 16'h0C0;
        #20
        run = 0;
        #60
        $stop;

   end
        endmodule

