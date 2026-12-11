module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
assign a=(x&y)|(x&z)|(y&z);
assign b=(x^y)|(y^z);
assign c=(x^a)|(y^a)|(z^a);
endmodule
