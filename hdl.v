module mux41_3b (
    input [2:0] a, b, c, d,
    input [1:0] sel,
    output reg [2:0] y
);

always @(*) begin 
    case (sel)
        2'b00: y = a;
        2'b01: y = b;
        2'b10: y = c;
        2'b11: y = d;
        default: y = 3'b000;
    endcase 
end 
endmodule 

module decoder2to4 (
    input [1:0] i,
    input en,
    output reg [3:0] o
);
always (*) begin
    if (!en)
        o = 4'b0000;
    else begin
        case (i) 
        2'b00: o = 4'b0001;
        2'b01: o = 4'b0010;
        2'b10: o = 4'b0100;
        2'b11: o = 4'b1000;
        endcase
    end
end
endmodule


module comparator_3bit (
    input [2:0] a, b,
    output gt, lt, eq
);
    assign gt = (a > b);
    assign lt = (a < b);
    assign eq = (a == b);
endmodule

module t_ff (
    input t, clk, rst_n,
    output reg q
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else if (t)
            q <= ~q;
    end
endmodule

module register_4bit_sync (
    input [3:0] data_in,
    input clk, rst_n, load,
    output reg [3:0] data_out
);
    always @(posedge clk) begin
        if (!rst_n)
            data_out <= 4'b0000;
        else if (load)
            data_out <= data_in;
    end
endmodule
