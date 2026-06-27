module tb_top;

reg clk,reset;

top uut(.clk(clk),.reset(reset));

initial begin
    $dumpfile("cpu_waveform.vcd"); // Creates the wave storage file
    $dumpvars(0, tb_top);

clk=0;
reset=1;
#5; reset=0;
$readmemh("registersval.txt", uut.Reg_top.registers);
#400;
$finish;
end

always begin
    #5 clk=~clk;

end

endmodule