module ALU(rs, rt, op_code, rd);
input [63:0] rs, rt;
input [4:0] op_code;
output [63:0] rd;

reg [63:0]rd;

always @(op_code)
begin
    if (op_code == 0)
        rd = rs + rt;
    else if(op_code == 1)
        rd = rs - rt;
    else if(op_code == 2)
        rd = rs >> rt;
    else if(op_code == 3)
        rd = rs << rt;
    else if(op_code == 4)
        rd = rs | rt;
    else if(op_code == 5)
        rd = rs & rt;
    else if(op_code == 8)
        rd = rs[15:0] * rt[15:0];
    else
        rd = 0000;

end
endmodule