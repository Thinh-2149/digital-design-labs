module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
assign a=x & ~y;
assign b=z & ~y;
assign c=(a^b) & ~y;
endmodule
