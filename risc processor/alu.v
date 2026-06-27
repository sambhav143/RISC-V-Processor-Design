module alu(A,B,alucontrolbits,aluresult,zero);

input[31:0] A,B;
input [3:0] alucontrolbits;
output reg [31:0] aluresult;
output zero;

always @(*) begin
    case(alucontrolbits)
        4'b0000:aluresult=A&B;
        4'b0001:aluresult=A|B;
        4'b0010:aluresult=A+B;
        4'b0110:aluresult=A-B;
        default: aluresult=32'd0;
    endcase
    
end
    assign zero=(aluresult==32'd0);


endmodule