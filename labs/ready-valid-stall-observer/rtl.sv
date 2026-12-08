module lab(
 input wire clk,
 input wire reset,
 input wire in_valid,
 input wire out_ready,
 input wire [7:0] in_data,
 output wire in_ready,
 output wire out_valid,
 output wire [7:0] out_data,
 output reg [3:0] stall_run,
 output reg accepted,
 output reg emitted
);

circuit original(.clk(clk),.reset(reset),.in_valid(in_valid),.out_ready(out_ready),.in_data(in_data),
 .in_ready(in_ready),.out_valid(out_valid),.out_data(out_data));
always @(posedge clk) begin
 if(reset) begin stall_run<=0; accepted<=0; emitted<=0; end
 else begin
  accepted<=in_valid && in_ready;
  emitted<=out_valid && out_ready;
  if(!out_valid || out_ready) stall_run<=0;
  else if(stall_run!=4'hf) stall_run<=stall_run+1'b1;
 end
end
endmodule
