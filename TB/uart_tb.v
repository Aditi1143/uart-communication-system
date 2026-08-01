module uart_tb;
reg clk,rst,start;
reg [7:0]data_in;
wire baud_tick,busy,data_valid;
wire[7:0] data_out;
wire serial_line;

baud_rate_generator baud_gen(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick)
);
uart_tx tx(.clk(clk),.rst(rst),.start(start),.data_in(data_in),
             .baud_tick(baud_tick),.data_tx(serial_line),.busy(busy));
uart_rx rx(.clk(clk),.rst(rst),.baud_tick(baud_tick),.data_rx(serial_line), .data_out(data_out),.data_valid(data_valid));
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, uart_tb);
end
  initial 
    clk=0;
always #5 clk=~clk;
always @(posedge baud_tick)
begin
    $display("time=%0t  TX_state=%0d RX_state=%0d TX_cnt=%0d RX_cnt=%0d serial=%b data=%h valid=%b",
             $time,
             tx.state,
             rx.state,
             tx.bit_counter,
             rx.bit_counter,
             serial_line,
             data_out,
             data_valid);
end

initial begin
    rst = 1;
    start = 0;
    data_in = 8'h00;

    #20;
    rst = 0;

    @(posedge clk);

    data_in = 8'h41;
    start = 1;

    @(posedge clk);
    start = 0;

    @(posedge data_valid);
    if(data_valid && data_out == 8'h41)
        $display("PASS : Received %h", data_out);
    else
        $display("FAIL : Received %h", data_out);
  
    #20;
    $finish;
end
endmodule