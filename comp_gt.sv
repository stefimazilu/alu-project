`timescale 1ns / 1ps

module comp_gt(
    input logic [3:0] in0,
    input logic [3:0] in1,
    input logic en,
    output logic out
);

always_comb begin
    if((in1 > in0) && en == 1) out = 1;
    else out = 0;
end

endmodule
