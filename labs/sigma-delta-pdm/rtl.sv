module lab (
  input wire clk,
  input wire reset,
  input wire [7:0] level,
  output reg pulse,
  output reg [7:0] residue
);
wire [8:0] total = {1'b0,residue} + {1'b0,level};
always @(posedge clk) if(reset) begin residue<=0; pulse<=0; end else begin residue<=total[7:0]; pulse<=total[8]; end
endmodule
