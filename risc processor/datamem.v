module datamem(clk,reset,address,memread,memwrite,write_to_mem,mem_read_out);
input [31:0] address,write_to_mem;
input memread,memwrite,clk,reset;
output [31:0] mem_read_out;

reg [31:0] datamemory[63:0];
integer k;

always @(posedge clk or posedge reset) begin
    if(reset) begin
        for(k=0;k<64;k++)
            datamemory[k]<=32'd0;
    end
    else begin
        if(memwrite) 
            datamemory[address]<=write_to_mem; 
    end
end
assign mem_read_out=memread ? datamemory[address] : 32'd0;

endmodule