module lab(input wire clk, input wire reset, input wire raw_sample, input wire [3:0] threshold, output wire filtered, output wire [3:0] pending, output reg transition, output reg [3:0] latency);
wire [3:0] limit = threshold < 2 ? 4'd2 : threshold > 8 ? 4'd8 : threshold;
wire [4:0] elapsed = {1'b0,pending}+5'd1;
circuit baseline(.clk(clk),.reset(reset),.raw_sample(raw_sample),.threshold(threshold),.filtered(filtered),.pending(pending));
always @(posedge clk) begin
 if (reset) begin latency <= 0; transition <= 0; end
 else begin
  transition <= raw_sample != filtered && elapsed >= {1'b0,limit};
  if (raw_sample != filtered && elapsed >= {1'b0,limit}) latency <= elapsed[3:0];
 end
end
endmodule
