`timescale 1ns / 1ps
module N_bit_alu_tb;
parameter N=8;
reg [N-1:0]a;
reg [N-1:0]b;
reg [3:0]opcode;
wire [N-1:0]z;
wire CARRY;
wire OVERFLOW;
wire ZERO;
wire SIGN;
N_bit_alu#(.N(N)) uut(
.a(a),.b(b),.opcode(opcode),.z(z),.CARRY(CARRY),.OVERFLOW(OVERFLOW),.ZERO(ZERO),.SIGN(SIGN));
initial begin
a = 0; b = 0; opcode = 0;
        #10;

        a = 8'd10; b = 8'd20; opcode = 4'b0000; 
        #10;

        a = 8'd30; b = 8'd10; opcode = 4'b0001;  
        #10;

        a = 8'd15; b = 0; opcode = 4'b0010;      
        #10;

        a = 8'd15; b = 0; opcode = 4'b0011;     
        #10;

        a = 8'd10; b = 8'd3; opcode = 4'b0100;   
        #10;

        a = 8'hAA; b = 8'hCC; opcode = 4'b0101; 
        #10;

        a = 8'hAA; b = 8'hCC; opcode = 4'b0110; 
        #10;

        a = 8'hAA; b = 8'hCC; opcode = 4'b0111;  
        #10;

        a = 8'hAA; b = 0; opcode = 4'b1000;      
        #10;
        a = 8'hFF; b = 8'h01; opcode = 4'b0000;
        #10;
        a = 8'd100; b = 8'd100; opcode = 4'b0000;
        #10;
        a = 8'd10; b = 8'd20; opcode = 4'b0001;
        #10;
        a = 8'd50; b = 8'd50; opcode = 4'b0001;   
        #10;
        a = 8'd25; b = 8'd25; opcode = 4'b0100;   
        #10;
        a = 8'h0F; b = 0; opcode = 4'b1000;  
        #10;
        $finish;  
    end


endmodule
