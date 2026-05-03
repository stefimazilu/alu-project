`timescale 1ns / 1ps

module rom(
    input logic [1:0] instr_addr,
    output logic [7:0] instr
);

always_comb begin
    case(instr_addr)
        2'b00: instr = 8'b1111_0000;
        2'b01: instr = 8'b1011_0000;
        //mux2 trebuie sa dea valoare 2 de la in0 => instr[3:0] = 0010
        // out = A << 2 => instr[4] = 0 (in0 = 2)
        //instr[6:5] = 00 (iesire din shift_left, e prima intrare din multiplexor)
        2'b10: instr = 8'b1000_0010; 
        //instr[3:0] = 1110 => 14
        2'b11: instr = 8'b1100_1110;
    endcase
end
endmodule
