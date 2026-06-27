module imm_gen(opcode,instruction_code,immediate);
input [6:0] opcode;
input[31:0] instruction_code;
output reg [31:0] immediate;

`include "opcodes.vh"

always @(*) begin
    case(opcode)
        load: immediate={{20{instruction_code[31]}},instruction_code[31:20]};
        store: immediate={{20{instruction_code[31]}},instruction_code[31:25],instruction_code[11:7]};
        SB_type: immediate={{20{instruction_code[31]}},instruction_code[7],instruction_code[30:25],instruction_code[11:8],1'b0};
        default: immediate=32'd0;
    endcase
end


endmodule