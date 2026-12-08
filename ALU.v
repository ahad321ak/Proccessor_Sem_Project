module ALU(a, b, op_code, out);
input [3:0] a, b;
input [2:0] op_code;
output [3:0] out;

reg [3:0]out;

always @(op_code)
begin
    if (op_code == 0)
        out = a + b;
    else if(op_code == 1)
        out = a - b;
    else if(op_code == 2)
        out = a | b;
    else if(op_code == 3)
        out = a & b;
    else if(op_code == 4)
        out = a >> b;
    else if(op_code == 5)
        out = a << b;
    else
        out = 0000;


end
endmodule