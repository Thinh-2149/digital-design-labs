module lab(
 input wire wclk,
 input wire rclk,
 input wire reset,
 input wire src_tick,
 input wire dst_tick,
 input wire offer,
 input wire take,
 input wire [7:0] payload,
 output reg req,
 output reg ack,
 output wire busy,
 output reg sent,
 output reg received,
 output reg [7:0] value_out
);

reg [7:0] held;
(* async_reg = "true" *) reg [1:0] ack_sync, req_sync;
assign busy=req!=ack_sync[1];
always @(posedge wclk) begin
 if(reset) begin req<=0; held<=0; ack_sync<=0; sent<=0; end
 else begin
  ack_sync<={ack_sync[0],ack}; sent<=offer && !busy;
  if(offer && !busy) begin held<=payload; req<=~req; end
 end
end
always @(posedge rclk) begin
 if(reset) begin ack<=0; req_sync<=0; received<=0; value_out<=0; end
 else begin
  req_sync<={req_sync[0],req}; received<=take && req_sync[1]!=ack;
  if(take && req_sync[1]!=ack) begin ack<=req_sync[1]; value_out<=held; end
 end
end
endmodule
