module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire hit0=y[7] && x[3:0]==y[3:0];
wire hit1=z[7] && x[3:0]==z[3:0];
assign a=hit0 ? 8'd16 : hit1 ? 8'd17 : {4'b0,x[3:0]};
assign b={7'b0,hit0||hit1};
assign c={7'b0,hit0&&hit1};
endmodule
