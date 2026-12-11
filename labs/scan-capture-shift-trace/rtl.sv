module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire [7:0] q;
wire serial_out;
reg [7:0] shifted;
scan_chain_registers chain(clk,reset,x[0],x[1],y[0],z,q,serial_out);
always @(posedge clk)
  if (reset) shifted <= 0;
  else shifted <= x[1] && !x[0] ? {7'b0,serial_out} : 0;
assign a=q;
assign b=shifted;
assign c={7'b0,serial_out};
endmodule
