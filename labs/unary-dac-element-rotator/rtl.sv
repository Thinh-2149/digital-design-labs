module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
reg [2:0] pointer;
reg [7:0] units;
reg [3:0] count;
reg [2:0] first;
wire [3:0] take=x>=8 ? 4'd8 : x[3:0];
integer k;
reg [7:0] mask;
always @* begin
  mask=0;
  for(k=0;k<8;k=k+1)
    if(k<take) mask[(pointer+k)&7]=1;
end
always @(posedge clk) begin
  if(reset) begin pointer<=0;units<=0;count<=0;first<=0; end
  else if(y[0]) begin first<=pointer;pointer<=pointer+take[2:0];units<=mask;count<=take; end
end
assign a=units;
assign b={2'b0,first,pointer};
assign c={4'b0,count};
endmodule
