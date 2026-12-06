module lab (
  input wire clk,
  input wire reset_n,
  output reg [1:0] stages,
  output reg ready
);
always @(posedge clk or negedge reset_n) if(!reset_n) stages<=0; else stages<={stages[0],1'b1};
always @* ready=stages[1];
endmodule
