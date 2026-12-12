module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire [7:0] nx=8'b0-x,ny=8'b0-y;
reg [7:0] i,q;
always @* case(z[1:0])
  0: begin i=x;q=y;end
  1: begin i=ny;q=x;end
  2: begin i=nx;q=ny;end
  3: begin i=y;q=nx;end
endcase
assign a=i;assign b=q;assign c={7'b0,(z[1:0]==1 && y==128) ||
  (z[1:0]==2 && (x==128||y==128)) || (z[1:0]==3 && x==128)};
endmodule
