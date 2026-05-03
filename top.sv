`timescale 1ns / 1ps

module top(
    input logic [1:0] instr_addr,
    input logic [3:0] A,
    input logic [3:0] B,
    output logic [3:0] out,
    output logic flag
);


logic [7:0] cod_instructiune;
logic [3:0] out_mux2_0;
logic [3:0] out_shl_0;
logic [3:0] out_sub_0;
logic [3:0] out_reverse_0;
logic [3:0] out_mux4_0;

rom rom_0(
    .instr_addr(instr_addr),
    .instr(cod_instructiune)
);

mux2 mux2_0(
    .in0(cod_instructiune[3:0]),
    .in1(B),
    .sel(cod_instructiune[4]),
    .out(out_mux2_0)
);

shift_left shift_left_0(
    .in0(A),
    .in1(out_mux2_0),
    .out(out_shl_0)
);

sub sub_0(
    .in0(A),
    .in1(out_mux2_0),
    .out(out_sub_0)
);

reverse reverse_0(
    .in0(out_mux2_0),
    .out(out_reverse_0)
);

mux4 mux4_0(
    .in0(out_shl_0),
    .in1(out_sub_0),
    .in2(out_mux2_0),
    .in3(out_reverse_0),
    .sel(cod_instructiune[6:5]),
    .out(out)
);

comp_gt comp_gt_0(
    .in0(4'b0101),
    .in1(out),
    .en(cod_instructiune[7]),
    .out(flag)
);

endmodule
