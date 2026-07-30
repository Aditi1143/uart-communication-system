module uart_rx_tb;
    reg clk;
    reg rst;
    reg baud_tick;
    reg data_rx;
    wire [7:0] data_out;
    wire data_valid;
    uart_rx dut (
        .clk(clk),
        .rst(rst),
        .baud_tick(baud_tick),
        .data_rx(data_rx),
        .data_out(data_out),
        .data_valid(data_valid)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, uart_rx_tb);
        clk = 0;
        end  

    always #5 clk = ~clk;
    task send_bit;
        input bit_value;
        begin
            data_rx = bit_value;

            #20;
            baud_tick = 1;

            #10;
            baud_tick = 0;
        end
    endtask
    task send_byte;
        input [7:0] data;
        integer i;
        begin
            send_bit(0);
            for(i = 0; i < 8; i = i + 1)
                send_bit(data[i]);
            send_bit(1);
        end
    endtask
    initial begin

        rst = 1;
        baud_tick = 0;
        data_rx = 1;    

        #20;
        rst = 0;
        send_byte(8'hA5);

        #50;

        $display("Received Data = %h", data_out);
        $display("Data Valid    = %b", data_valid);

        #50;
        $finish;

    end

endmodule
