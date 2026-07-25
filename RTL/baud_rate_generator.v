module baud_rate_generator(input clk,rst,output reg baud_tick);
  reg [12:0] counter;
 always@(posedge clk)
begin 
  if(rst)
   begin
    counter<=0;
    baud_tick<=0;
   end
  else if(counter==13'd5207)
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