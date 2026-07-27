module uart_tx_tb;
reg clk,rst,start;
  reg [7:0] data_in;
  wire baud_tick;
  wire data_tx,busy;
  baud_rate_generator baud_gen(.clk(clk),.rst(rst),.baud_tick(baud_tick)
    );
  uart_tx   dut(.clk(clk),.rst(rst),.baud_tick(baud_tick),.start(start),.data_in(data_in),.data_tx(data_tx),.busy(busy));
  always #5 clk=~clk;
  initial begin
     $dumpfile("dump.vcd");
  $dumpvars(0, uart_tx_tb);
    clk=0;
    rst=1;
    start=0;
data_in=8'h00;
    #10 rst=0;
   start=1;
   data_in=8'h41;
    #20 start=0;
#53000 $finish;
  end
  endmodule

  