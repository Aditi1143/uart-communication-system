module uart_tx(
  input clk,rst,start,
  input [7:0] data_in,
  input baud_tick,
  output reg data_tx,
  output reg busy);
  reg [2:0] bit_counter;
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
            data_tx<=0;
            if(baud_tick)
              begin
               state<=DATA;
               end
          end
        DATA:
          begin
            if(baud_tick)
              begin
     data_tx <= byte_tx[bit_counter];
            if(bit_counter==7)
              begin  
                state<=STOP;
              end
            else
              begin
                bit_counter<=bit_counter+1;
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
    
                
            
          
