module register_file(reg_no, register);
input [2:0] reg_no;
output register;

reg [63:0] REGISTER_FILE [7:0];

initial begin
    REGISTER_FILE[0] = 00000;
    REGISTER_FILE[1] = 00000;
    REGISTER_FILE[2] = 00000;
    REGISTER_FILE[3] = 00000;
    REGISTER_FILE[4] = 00000;       //Status Register
    REGISTER_FILE[5] = 00000;
    REGISTER_FILE[6] = 00000;
    REGISTER_FILE[7] = 00000;

end
endmodule