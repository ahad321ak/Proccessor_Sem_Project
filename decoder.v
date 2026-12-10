module decoder(inst, op_code, mode, shamt, const, address, rd, rs, rt, M);
input [23:0]inst;
output [4:0]op_code, shamt;
output [3:0]rd, rs, rt;
output [1:0]mode;
output [9:0]const;
output [7:0]address;
output M;

reg [4:0]op_code, shamt;
reg [3:0]rd, rs, rt;
reg [1:0]mode;
reg [9:0]const;
reg [7:0]address;
reg M;

initial begin
    op_code = inst[4:0];
    rd = inst[7:5];
    rs = inst[10:8];
    rt = inst[13:11];
    shamt = inst[19:14];
    mode = inst[21:20];
    M = inst[22];
    const = inst[19:11];
    address = inst[12:5];

end
endmodule