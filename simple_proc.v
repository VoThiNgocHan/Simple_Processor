module proc (
    input clk, run, rstn,
    input [15:0] Din,
    output done,
    output reg [15:0] bus_wires,
    output wire [15:0] out_R0, out_R1, out_R2, out_R3, out_R4, out_R5,
                       out_R6, out_R7
);

wire [7:0] Rin, Rout;
wire [15:0] R0, R1, R2, R3, R4, R5, R6, R7;
wire [15:0] A, G;
wire [8:0] IR;
wire [2:0] opcode;
wire [7:0] Xreg, Yreg;
wire [15:0] sum;

wire IRin, Gout, Dinout, Ain, AddSub, Gin;

regn reg0(clk, Rin[0], rstn, bus_wires, R0);
regn reg1(clk, Rin[1], rstn, bus_wires, R1);
regn reg2(clk, Rin[2], rstn, bus_wires, R2);
regn reg3(clk, Rin[3], rstn, bus_wires, R3);
regn reg4(clk, Rin[4], rstn, bus_wires, R4);
regn reg5(clk, Rin[5], rstn, bus_wires, R5);
regn reg6(clk, Rin[6], rstn, bus_wires, R6);
regn reg7(clk, Rin[7], rstn, bus_wires, R7);

regn #(.n(9)) regIR (clk, IRin, rstn, Din[8:0], IR);
regn regA (clk, Ain, rstn, bus_wires, A);

assign sum = AddSub? (A-bus_wires): (A+bus_wires);
regn regG (clk, Gin, rstn, sum, G);

assign out_R0 = R0, out_R2 = R2, out_R3 = R3;
assign out_R1 = R1, out_R4 = R4, out_R5 = R5;
assign out_R6 = R6, out_R7 = R7;


always @(*) begin
    if (Rout[0]) bus_wires = R0;
    else if (Rout[1]) bus_wires = R1;
    else if (Rout[2]) bus_wires = R2;
    else if (Rout[3]) bus_wires = R3;
    else if (Rout[4]) bus_wires = R4;
    else if (Rout[5]) bus_wires = R5;
    else if (Rout[6]) bus_wires = R6; 
    else if (Rout[7]) bus_wires = R7;
   // else if (Dinout) bus_wires = Din;
    else if (Gout) bus_wires = G;
    else bus_wires = Din;
end 

ctrl_unit control ( run, clk, rstn, IR, Rin, Rout, Dinout, Gout, 
IRin, Ain, Gin, AddSub, done, Tstep_Q);

endmodule 

module dec3to8(
    input [2:0] W,
    input en,   
    output reg [7:0] Y
);
always @(*) begin
  if(!en)   
    Y = 8'b00000000;
  else begin
    case (W) 
        3'b000: Y = 8'b00000001;
        3'b001: Y = 8'b00000010;
        3'b010: Y = 8'b00000100;
        3'b011: Y = 8'b00001000;
        3'b100: Y = 8'b00010000;
        3'b101: Y = 8'b00100000;
        3'b110: Y = 8'b01000000;
        3'b111: Y = 8'b10000000;
        default: Y = 8'b00000000;
    endcase
  end
end
endmodule

module regn #(parameter n = 16) (
    input clk, en, rstn,
    input [n-1:0] D,
    output reg [n-1:0] Q
);
always @(posedge clk or negedge rstn) begin
    if (!rstn)
        Q = 16'b0;
    else begin
        if (en) 
            Q <= D;
    end
end
endmodule

module ctrl_unit(
    input run, clk, rstn,
    input [8:0] IR,
    output reg [7:0] Rin,
    output reg [7:0] Rout,
    output reg Dinout, Gout, IRin, Ain, 
    output reg Gin, AddSub, done,
    output reg [1:0] Tstep_Q
);
wire [2:0] opcode;
wire [7:0] Xreg, Yreg;
parameter T0 = 2'b00, T1 = 2'b01, T2 = 2'b10, T3 = 2'b11 ;
parameter mv = 3'b000, mvi = 3'b001, add = 3'b010, sub = 3'b011;
reg [1:0] Tstep_D;

assign opcode = IR[8:6];
dec3to8 decX (IR[5:3], 1'b1, Xreg);
dec3to8 decY (IR[2:0], 1'b1, Yreg);

always @(posedge clk or negedge rstn) begin
    if(!rstn) Tstep_Q <= T0;
    else Tstep_Q <= Tstep_D;
end

always @(*) begin
    done = 1'b0;
    Tstep_D = Tstep_Q;
    Rin = 8'b0;
    Rout = 8'b0;
    IRin = 1'b0;
    Gin = 1'b0;
    Gout = 1'b0;
    Dinout = 1'b0;
    AddSub = 1'b0;
    Ain = 1'b0; 

    case (Tstep_Q) 
        T0: begin
            if (!run) Tstep_D = T0;
            else begin
                IRin = 1'b1;
                Tstep_D = T1;
            end
        end 
        T1: begin
            case (opcode)
                3'b000: begin //mv
                    Rout = Yreg;
                    Rin = Xreg;
                    done = 1'b1;
                    Tstep_D = T0;
                end
                3'b001: begin //mvi
                    Rin = Xreg;
                    Dinout = 1'b1;
                    done = 1'b1;
                    Tstep_D = T0;
                end
                3'b010, 3'b011: begin //addsub
                    Rout = Xreg;
                    Ain = 1'b1;
                    Tstep_D = T2;
                end
            endcase 
        end
        T2: begin
            case (opcode)
                3'b010: begin
                    Gin = 1'b1;
                    Rout = Yreg;
                    Tstep_D = T3;
                end
                3'b011: begin
                    Gin = 1'b1;
                    Rout = Yreg;
                    AddSub = 1'b1;
                    Tstep_D = T3;
                end
            endcase
        end
        T3: begin
            case (opcode)
                3'b010: begin
                    Gout = 1'b1;
                    Rin = Xreg;
                    done = 1'b1;
                    Tstep_D = T0;
                end
                3'b011: begin
                    Rin = Xreg;
                    Gout = 1'b1;
                    done = 1'b1;
                    Tstep_D = T0;
                end
            endcase
        end
    endcase
end

endmodule

