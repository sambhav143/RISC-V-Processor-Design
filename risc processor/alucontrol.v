module alucontrol(ALUop,func7,func3,alucontrol_out);

input [1:0] ALUop;
input func7;
input [2:0] func3;
output reg [3:0] alucontrol_out;

always @(*) begin
    casez({ALUop,func7,func3})
        6'b00????: alucontrol_out=4'b0010;
        6'b?1????: alucontrol_out=4'b0110;
        6'b1?0000: alucontrol_out=4'b0010;
        6'b1?1000: alucontrol_out=4'b0110;
        6'b1?0111: alucontrol_out=4'b0000;
        6'b1?0110: alucontrol_out=4'b0001;
        default:alucontrol_out=4'b1111;
    endcase
end

endmodule