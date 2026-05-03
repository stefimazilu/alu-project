`timescale 1ns / 1ps

module tb_top();

logic [1:0] instr_addr;
logic [3:0] A;
logic [3:0] B;
logic [3:0] out;
logic flag;


initial begin
    assign A = 4'b0010;
    assign B = 4'b1000;
    
    instr_addr = 2'b00;
    #3 instr_addr = 2'b01; 
    #3 instr_addr = 2'b10; 
    #3 instr_addr = 2'b11;

end

initial #12 $stop();


top dut(
    .instr_addr(instr_addr),
    .A(A),
    .B(B),
    .out(out),
    .flag(flag)
);
endmodule
