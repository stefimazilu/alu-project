`timescale 1ns / 1ps

module shift_left(
    input logic [3:0] in0,
    input logic [3:0] in1,
    output logic [3:0] out
);

//Deplasarea se va face reținând doar numărul necesar de biți din in1 =>
// => in1 este pe 4 biti, adica poate fi deplasat cu 0,1,2,3 pozitii (nr.biti-1)
// si pentru a reprezenta aceste valori avem nevoie de 2 biti (00,01,10,11)

assign out = in0 << in1[1:0];

endmodule
