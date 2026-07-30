module uart_rx(
    input clk,
    input rst,
    input baud_tick,
    input data_rx,
    output reg [7:0] data_out,
    output reg data_valid
);

reg [2:0] bit_counter;
reg [1:0] state;

localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

always @(posedge clk)
begin
    if (rst)
    begin
        state <= IDLE;
        data_out <= 0;
        bit_counter <= 0;
        data_valid <= 0;
    end
    else
    begin
        case(state)

            IDLE:
            begin
                data_valid <= 0;
                if (!data_rx)
                begin
                    bit_counter <= 0;
                    state <= START;
                end
            end

            START:
            begin
                if (baud_tick)
                begin
                    state <= DATA;
                end
            end

            DATA:
            begin
                if (baud_tick)
                begin
                    data_out[bit_counter] <= data_rx;

                    if (bit_counter == 7)
                    begin
                        state <= STOP;
                    end
                    else
                    begin
                        bit_counter <= bit_counter + 1;
                    end
                end
            end

            STOP:
            begin
                if (baud_tick)
                begin
                    if (data_rx)
                        data_valid <= 1;
                    else
                        data_valid <= 0;

                    bit_counter <= 0;
                    state <= IDLE;
                end
            end

        endcase
    end
end

endmodule