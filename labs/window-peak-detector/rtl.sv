module lab (
  input wire clk,
  input wire reset,
  input wire new_window,
  input wire valid,
  input wire [7:0] sample,
  output reg [7:0] peak,
  output reg seen
);
always @(posedge clk) begin if(reset || new_window) begin peak<=0; seen<=0; end else if(valid) begin if(!seen || sample>peak) peak<=sample; seen<=1; end end
endmodule
