module lab(
 input wire clk,
 input wire reset,
 input wire start,
 input wire miso,
 input wire [7:0] tx_data,
 output reg cs_n,
 output reg sclk,
 output reg mosi,
 output reg busy,
 output reg done,
 output reg [7:0] rx_data,
 output wire base_cs_n,
 output wire base_sclk,
 output wire base_done
);

circuit original(.clk(clk),.reset(reset),.start(start),.miso(miso),.tx_data(tx_data),
 .cs_n(base_cs_n),.sclk(base_sclk),.mosi(),.busy(),.done(base_done),.rx_data());
reg [7:0] send_word, receive_word;
reg [2:0] bit_position;
reg half_count, finish_pending;
always @(posedge clk) begin
 if(reset) begin
  cs_n<=1; sclk<=0; mosi<=0; busy<=0; done<=0; rx_data<=0;
  send_word<=0; receive_word<=0; bit_position<=0; half_count<=0; finish_pending<=0;
 end else begin
  done<=0;
  if(!busy) begin
   if(start) begin
    cs_n<=0; busy<=1; send_word<=tx_data; mosi<=tx_data[7];
    bit_position<=7; half_count<=0; receive_word<=0;
   end
  end else if(!half_count) half_count<=1;
  else begin
   half_count<=0;
   if(finish_pending) begin
    cs_n<=1; busy<=0; done<=1; rx_data<=receive_word; finish_pending<=0;
   end else if(!sclk) begin sclk<=1; receive_word[bit_position]<=miso; end
   else begin
    sclk<=0;
    if(bit_position==0) finish_pending<=1;
    else begin bit_position<=bit_position-1'b1; mosi<=send_word[bit_position-1'b1]; end
   end
  end
 end
end
endmodule
