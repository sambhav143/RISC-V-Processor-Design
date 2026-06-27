module regwrite_mux(alu_output, mem_read_data, memtoreg_mux , writedata_reg);
input [31:0] alu_output, mem_read_data;
input memtoreg_mux;
output[31:0] writedata_reg;

assign writedata_reg=memtoreg_mux ? mem_read_data : alu_output;

endmodule