module top(clk,reset);

input clk,reset;
wire [31:0] pc_top,instr_top,write_in_reg_top,data1_top,data2_top,immed_top,alu_in2_top,aluresult_top,mem_read_out_top,pc_next_top,pc_branch_next_top,pc_in_top;
wire regwrite_top,branch_top, memread_top, memtoreg_top ,memwrite_top, ALUsrc_top,zero_top;
wire [3:0] alucontrol_top;
wire [1:0] ALUop_top;

program_counter PC(.clk(clk),.reset(reset),.pc_in(pc_in_top),.pc_out(pc_top));

instruction_mem instr_mem(.read_address(pc_top), .instruction_code(instr_top));

 register_file Reg_top(.clk(clk), .reset(reset), .rs1(instr_top[19:15]), .rs2(instr_top[24:20]), .rd(instr_top[11:7]), .write_data(write_in_reg_top), .regwrite(regwrite_top), .data1(data1_top), .data2(data2_top));

 imm_gen imm_top(.opcode(instr_top[6:0]),.instruction_code(instr_top),.immediate(immed_top));

 control control_top(.instruction_code(instr_top[6:0]), .branch(branch_top), .memread(memread_top), .memtoreg(memtoreg_top), .ALUop(ALUop_top),.memwrite(memwrite_top), .ALUsrc(ALUsrc_top), .regwrite(regwrite_top));

 alumux mux1(.read_data2(data2_top), .immediate(immed_top), .alusrc(ALUsrc_top) , .alu_in2(alu_in2_top));

 alucontrol alucontrolmodule(.ALUop(ALUop_top),.func7(instr_top[30]),.func3(instr_top[14:12]),.alucontrol_out(alucontrol_top));

 alu alu_top(.A(data1_top),.B(alu_in2_top),.alucontrolbits(alucontrol_top),.aluresult(aluresult_top),.zero(zero_top));

 datamem data_top(.clk(clk),.reset(reset),.address(aluresult_top),.memread(memread_top),.memwrite(memwrite_top),.write_to_mem(data2_top),.mem_read_out(mem_read_out_top));

 regwrite_mux mux2(.alu_output(aluresult_top), .mem_read_data(mem_read_out_top), .memtoreg_mux(memtoreg_top) , .writedata_reg(write_in_reg_top));

 pc_adder pc_add(.pc(pc_top), .pc_next(pc_next_top));

 pc_branchadder pc_add_branch(.pc_current(pc_top),.imm_value(immed_top),.pc_branch_next(pc_branch_next_top));

 pc_mux pc_branch_mux(.pc_branch(pc_branch_next_top), .pc_normal_next(pc_next_top), .pc_branch_select(branch_top & zero_top) , .pc_next_final(pc_in_top));

endmodule