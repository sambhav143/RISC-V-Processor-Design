module pc_branchadder(pc_current,imm_value,pc_branch_next);

input [31:0] pc_current,imm_value;
output [31:0] pc_branch_next;

assign pc_branch_next=pc_current+imm_value;

endmodule