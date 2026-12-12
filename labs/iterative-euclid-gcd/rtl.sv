module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
reg [7:0] u,v,answer;
reg busy,valid;
always @(posedge clk) begin
  if(reset) begin u<=0;v<=0;answer<=0;busy<=0;valid<=0;end
  else begin
    valid<=0;
    if(!busy && z[0]) begin u<=x;v<=y;busy<=1;end
    else if(busy) begin
      if(u==0 || v==0 || u==v) begin answer<=u==0?v:u;busy<=0;valid<=1;end
      else if(u>v) u<=u-v;
      else v<=v-u;
    end
  end
end
assign a=answer;assign b={7'b0,busy};assign c={7'b0,valid};
endmodule
