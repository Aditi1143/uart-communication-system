module tb_baud_rate_generator;
  reg clk,rst;
wire baud_tick;
  baud_rate_generator dut(.clk(clk),.rst(rst), .baud_tick(baud_tick));
  initial begin
$dumpfile("baud_rate_generator.vcd");
$dumpvars(0, tb_baud_rate_generator);
clk=0;
rst=1;#40;
rst=0;
#120000;$finish;
  end
always begin
#10 clk=~clk;
end
  
endmodule