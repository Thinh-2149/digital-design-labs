module lab(
 input wire clk,
 input wire reset,
 input wire rx,
 output wire rx_valid,
 output wire framing_error,
 output wire [7:0] data_out,
 output reg [7:0] good_total,
 output reg [7:0] bad_total
);

circuit original(.clk(clk),.reset(reset),.send(1'b0),.rx(rx),.data_in(8'b0),.tx(),.tx_busy(),
 .rx_valid(rx_valid),.framing_error(framing_error),.data_out(data_out));
always @(posedge clk) begin
 if(reset) begin good_total<=0; bad_total<=0; end
 else begin
  if(rx_valid && good_total!=8'hff) good_total<=good_total+1'b1;
  if(framing_error && bad_total!=8'hff) bad_total<=bad_total+1'b1;
 end
end
endmodule
