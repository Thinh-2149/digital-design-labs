module lab (
  input wire signed [7:0] raw,
  input wire signed [7:0] offset,
  output reg signed [7:0] corrected,
  output reg clipped
);
wire signed [8:0] delta = {raw[7],raw}-{offset[7],offset};
always @* begin clipped=1; if(delta>9'sd127)corrected=8'sd127; else if(delta< -9'sd128)corrected=-8'sd128; else begin clipped=0;corrected=delta[7:0];end end
endmodule
