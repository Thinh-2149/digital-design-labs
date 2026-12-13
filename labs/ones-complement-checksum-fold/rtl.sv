module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
wire [16:0] sum={1'b0,x,y}+{1'b0,z,z};
wire [15:0] folded=sum[15:0]+sum[16];
assign {a,b}=~folded;
assign c={7'b0,sum[16]};
endmodule
