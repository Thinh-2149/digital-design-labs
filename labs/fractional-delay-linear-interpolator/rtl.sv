module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
wire [8:0] w0=9'd256-{1'b0,z};
wire [16:0] product0=x*w0;
wire [15:0] product1=y*z;
wire [16:0] total=product0+product1;
assign a=total[15:8];
assign b=total[7:0];
assign c={7'b0,total[7:0]!=0};
endmodule
