module ALU(rs, rt, op_code, mode, rd, shamt, const);
input [63:0] rs, rt;
input [1:0] mode;
input [8:0] const;
input [4:0] op_code, shamt;
output [63:0] rd;

reg [31:0] TEMP;

reg [63:0]rd;
reg [15:0]hi;
reg [15:0]lo;

wire [15:0]rs_low, rt_low;

assign rs_low = rs[15:0];
assign rt_low = rt[15:0];

always @(*)
begin
    case (mode)
        00:
            if (op_code == 0) 
                rd = rs_low + rt_low;       //Addition
            else if(op_code == 1)
                rd = rs_low - rt_low;       //Subtraction
            else if(op_code == 2)
                rd = rs >> shamt;           //Shifting Right
            else if(op_code == 3)
                rd = rs << shamt;           //Shifting Left
            else if(op_code == 4)
                rd = rs | rt;               //OR
            else if(op_code == 5)
                rd = rs & rt;               //AND
            else if(op_code == 6)
                rd = rs_low + const;        //Add Immediate
            else if(op_code == 7)
                rd[15:0] = const;           //Load Immediate
            else if(op_code == 8)
            begin
                TEMP = rs[15:0] * rt[15:0]; //Multiplication
                hi = TEMP[31:16];
                lo = TEMP[15:0];
            end
            else if(op_code == 9)
                rd = hi;                    //mfhi
            else if(op_code == 10)
                rd = lo;                    //mflo
            else if(op_code == 11)
                rd = rs;
            else if(op_code == 12)
                rd =rs;
            else if(op_code == 13)
                rd=rs_low;
            else if(op_code == 14)
                rd =rs;
            else if(op_code == 15)
                rd = rs;
            else
                rd = 0000;
        01:
            if (op_code == 16)   
            rd=shamt;
    endcase

end
endmodule