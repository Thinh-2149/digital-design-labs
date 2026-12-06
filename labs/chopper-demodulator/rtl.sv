module lab (
  input wire clk,
  input wire reset,
  input wire enable,
  input wire phase,
  input wire signed [7:0] sample,
  output reg signed [15:0] acc
);
wire signed [15:0] sample_full = {{8{sample[7]}},sample};
always @(posedge clk) if(reset) acc<=0; else if(enable) acc<=acc+(phase ? -sample_full : sample_full);
endmodule
