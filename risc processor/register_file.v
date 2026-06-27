module register_file(input clk, input reset, input [4:0] rs1, input [4:0] rs2, input [4:0] rd, input [31:0] write_data, input regwrite, output [31:0] data1, output [31:0] data2);

reg [31:0] registers[31:0];
integer k;

initial begin
        $readmemh("registersval.txt", registers);
    end

always @(posedge clk or posedge reset) begin
    if(reset) begin
        for(k=0;k<32;k++) begin
            registers[k]<=32'h00000000;
        end
    end
    else if(regwrite) begin
        registers[rd]<=write_data;
    end

end
assign data1=registers[rs1];
assign data2=registers[rs2];

endmodule