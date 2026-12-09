module lab(
 input wire clk,
 input wire reset,
 input wire put,
 input wire commit,
 input wire drop,
 input wire take,
 input wire [7:0] payload,
 output reg staged,
 output reg ready,
 output wire [7:0] visible
);

reg [7:0] candidate, published;
assign visible=ready ? published : 0;
always @(posedge clk) begin
 if(reset) begin staged<=0; ready<=0; candidate<=0; published<=0; end
 else begin
  if(take) ready<=0;
  if(drop) staged<=0;
  else if(commit && staged && (!ready || take)) begin
   published<=candidate; ready<=1; staged<=0;
  end else if(put && !staged) begin candidate<=payload; staged<=1; end
 end
end
endmodule
