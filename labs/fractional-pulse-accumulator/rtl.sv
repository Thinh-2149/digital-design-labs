module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [7:0] residue;
reg pulse;
wire [8:0] sum={1'b0,residue}+{1'b0,x};
always @(posedge clk) begin
  if(reset) begin residue<=0;pulse<=0;end
  else if(y[0]) begin residue<=sum[7:0];pulse<=sum[8];end
  else pulse<=0;
end
assign a=residue;assign b={7'b0,pulse};assign c={7'b0,y[0]};
endmodule
