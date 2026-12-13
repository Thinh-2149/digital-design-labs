module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
wire signed [8:0] u={x[7],x};
wire signed [8:0] v={y[7],y};
wire [8:0] add=u+v,sub=u-v;
assign a=add[7:0];
assign b=sub[7:0];
assign c={6'b0,sub[8],add[8]};
endmodule
