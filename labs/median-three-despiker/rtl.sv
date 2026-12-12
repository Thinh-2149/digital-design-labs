module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire [7:0] lo=x<y?x:y, hi=x>y?x:y;
assign a=z<lo?lo:z>hi?hi:z;
assign b={7'b0,a!=y};assign c=x>z?x-z:z-x;
endmodule
