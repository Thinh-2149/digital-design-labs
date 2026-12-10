module lab(
 input wire clk,
 input wire reset,
 input wire push,
 input wire pop,
 input wire [7:0] addr_in,
 output reg [2:0] depth,
 output wire [7:0] top,
 output reg [7:0] returned,
 output reg pop_valid
);

reg [7:0] slot[0:3];
assign top=depth==0 ? 0 : slot[depth-1'b1];
always @(posedge clk) begin
 if(reset) begin depth<=0; returned<=0; pop_valid<=0; end
 else begin
  pop_valid<=pop && depth!=0;
  if(pop && depth!=0) returned<=top;
  if(push && pop && depth!=0) slot[depth-1'b1]<=addr_in;
  else if(pop && depth!=0) depth<=depth-1'b1;
  else if(push && depth<4) begin slot[depth]<=addr_in; depth<=depth+1'b1; end
 end
end
endmodule
