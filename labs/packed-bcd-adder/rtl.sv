module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
wire invalid=x[3:0]>9 || x[7:4]>9 || y[3:0]>9 || y[7:4]>9;
wire [4:0] lo={1'b0,x[3:0]}+{1'b0,y[3:0]}+{4'b0,z[0]};
wire [4:0] hi={1'b0,x[7:4]}+{1'b0,y[7:4]}+{4'b0,lo>=10};
wire [4:0] t=hi>=10 ? hi-10 : hi;
wire [4:0] o=lo>=10 ? lo-10 : lo;
assign a=invalid?0:{t[3:0],o[3:0]};
assign b={7'b0,!invalid && hi>=10};
assign c={7'b0,invalid};
endmodule
