module instruction_mem(input [31:0] read_address, output [31:0] instruction_code);

reg [7:0] I_mem[255:0];

initial begin
            $readmemh("program.txt", I_mem);
        end


    assign instruction_code={I_mem[read_address+3],I_mem[read_address+2],I_mem[read_address+1],I_mem[read_address]};

endmodule