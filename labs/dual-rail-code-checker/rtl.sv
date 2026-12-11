module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
assign a=x & ~y & z;
assign b=~(x^y) & z;
assign c=(x&y) & z;
endmodule
