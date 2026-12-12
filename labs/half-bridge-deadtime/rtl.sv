module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [1:0] active;
reg [7:0] blank;
always @(posedge clk) begin
  if(reset) begin active<=0;blank<=0;end
  else if(active!=0 && active!=x[1:0]) begin active<=0;blank<=y;end
  else if(blank!=0) blank<=blank-1;
  else if(x[1:0]==1 || x[1:0]==2) active<=x[1:0];
end
assign a={7'b0,active==1};assign b={7'b0,active==2};assign c=blank;
endmodule
