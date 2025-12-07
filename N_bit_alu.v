module N_bit_alu #(parameter N=8)(
input [N-1:0]a,
input [N-1:0]b,
input [3:0]opcode,
output reg [N-1:0]z,
output reg SIGN,
output reg ZERO,
output reg OVERFLOW,
output reg CARRY
);
reg [2*N-1:0]full_pdt; // register for my full product to store

always@(*) begin
case(opcode) // cases on opcode when it will do which operation
4'b0000:  begin
{CARRY,z}=a+b; 
SIGN=z[N-1]; //msb will tell sign
ZERO=(z==0); //condition of zero
OVERFLOW=(a[N-1]==b[N-1] && z[N-1]!==a[N-1]); //overflow happens when if adding two positive or negative no gives opposite sign result
end
4'b0001: begin 
{CARRY,z}=a-b;
SIGN=z[N-1];
ZERO=(z==0);
OVERFLOW=(a[N-1]!==b[N-1] && z[N-1]!==a[N-1]); //same as of previous
end
4'b0010:begin
{CARRY,z}=a+1;
SIGN=z[N-1];
ZERO=(z==0);
OVERFLOW=(a[N-1]==0 && z[N-1]==1); //here i take largest possible value of inout here the msb will be 0 if output msb is 1 then clearly overflow
end
4'b0011:begin
{CARRY,z}=a-1;
SIGN=z[N-1];
ZERO=(z==0);
OVERFLOW=(a[N-1]==1 && z[N-1]==0); //same as of previous
end
4'b0100:begin
full_pdt=a*b;
z= full_pdt[N-1:0]; // as in que given first half should ne my full pdt
OVERFLOW=|full_pdt[2*N-1:N]; // other will be overflow
CARRY=OVERFLOW; // overflow in pdt will be also carry
SIGN=z[N-1];
ZERO=(z==0);
end
4'b0101: z=a|b; //or operation
4'b0110: z=a&b; //and operation
4'b0111: z=a^b; //xor
4'b1000: z=~a;  //not
4'b1001:z = a << b; //right shift
4'b1010:z = a >> b; //left shift
4'b1011:z = (a << b) | (a >> (N-b)); 
4'b1100:z = (a >> b) | (a << (N-b));
endcase
end
endmodule
