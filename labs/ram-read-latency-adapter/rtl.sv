module lab(
 input wire clk,
 input wire reset,
 input wire offer,
 input wire take,
 input wire [7:0] mem_data,
 output wire in_ready,
 output reg out_valid,
 output wire [7:0] value_out
);

reg pending;
reg [7:0] staged, data_hold;
assign in_ready=!pending && (!out_valid || take);
assign value_out=out_valid ? data_hold : 0;
always @(posedge clk) begin
 if(reset) begin pending<=0; out_valid<=0; staged<=0; data_hold<=0; end
 else begin
  if(take) out_valid<=0;
  if(pending && (!out_valid || take)) begin pending<=0; data_hold<=staged; out_valid<=1; end
  else if(offer && in_ready) begin staged<=mem_data; pending<=1; end
 end
end
endmodule
