module alumux(read_data2, immediate, alusrc , alu_in2);
input [31:0] read_data2, immediate;
input alusrc;
output[31:0] alu_in2;

assign alu_in2=alusrc ? immediate : read_data2;

endmodule