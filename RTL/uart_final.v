module baud_rate_generator(input clk,rst,output reg baud_tick);
  reg [12:0] counter;
 always@(posedge clk)
begin 
  if(rst)
   begin
    counter<=0;
    baud_tick<=0;
   end
  else if(counter==13'd9)
    begin 
      counter<=0;
  baud_tick<=1;
    end
  else 
    begin
    counter<=counter+1;
  baud_tick<=0;
    end
end 
endmodule
module uart_tx(
  input clk,rst,start,
  input [7:0] data_in,
  input baud_tick,
  output reg data_tx,
  output reg busy);
  reg [3:0] bit_counter;
  reg [7:0] byte_tx;
  reg [1:0] state;
  localparam [1:0] IDLE=2'b00;
  localparam [1:0] START=2'b01;
  localparam [1:0] DATA=2'b10;
  localparam [1:0] STOP=2'b11;
  always@(posedge clk)
  begin
    if(rst)
      begin
        state<=IDLE;
        data_tx<=1;
        busy<=0;
        bit_counter<=0;
        byte_tx<=0;
      end
    else
      begin
      case(state)
      IDLE:
        begin
          if(!start)
          begin
          busy<=0;
          data_tx<=1;
          end
          else
            begin
              busy<=1;
              byte_tx<=data_in;
              data_tx<=0;
              bit_counter<=0;
              state<= START;
    end
end
       START:
   begin
    if(baud_tick)
    begin
        data_tx <= byte_tx[0];
        bit_counter <= 1;
        state <= DATA;
    end
   end

    DATA:
   begin
    if(baud_tick)
    begin
        if(bit_counter < 8)
        begin
            data_tx <= byte_tx[bit_counter];
            bit_counter <= bit_counter + 1;
        end
        else
        begin
            state <= STOP;
        end
       end
      end
        STOP:
          begin
            data_tx<=1;
            if(baud_tick)
              begin
                state<=IDLE;
                data_tx<=1;
                busy<=0;
              end
          end
      endcase
      end
  end
    endmodule
module uart_rx(
    input clk,
    input rst,
    input baud_tick,
    input data_rx,
    output reg [7:0] data_out,
    output reg data_valid
);

  reg [3:0] bit_counter;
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