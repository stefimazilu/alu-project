`timescale 1ns / 1ps

module reverse(
    input logic [3:0] in0,
    output logic [3:0] out
);

assign out = {in0[0], in0[1], in0[2], in0[3]};

endmodule
