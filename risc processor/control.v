module control(instruction_code, branch, memread, memtoreg, ALUop,memwrite, ALUsrc, regwrite);

input [6:0] instruction_code;
output reg branch,memread,memtoreg,memwrite,ALUsrc,regwrite;
output reg [1:0] ALUop;
`include "opcodes.vh"

always @(*) begin
    case(instruction_code)

        Rtype: {ALUsrc,memtoreg,regwrite,memread,memwrite,branch,ALUop}=8'b00100010;
        load: {ALUsrc,memtoreg,regwrite,memread,memwrite,branch,ALUop}=8'b11110000;
        store: {ALUsrc,memtoreg,regwrite,memread,memwrite,branch,ALUop}=8'b10001000;
        SB_type: {ALUsrc,memtoreg,regwrite,memread,memwrite,branch,ALUop}=8'b00000101;
        default: {ALUsrc,memtoreg,regwrite,memread,memwrite,branch,ALUop}=8'b00000000;

    endcase
end

endmodule