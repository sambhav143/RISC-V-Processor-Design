module pc_mux(pc_branch, pc_normal_next, pc_branch_select , pc_next_final);
input [31:0] pc_branch, pc_normal_next;
input pc_branch_select;
output[31:0] pc_next_final;

assign pc_next_final=pc_branch_select ? pc_branch : pc_normal_next;

endmodule