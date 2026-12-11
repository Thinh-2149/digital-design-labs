module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire to_a=x[0];
wire to_b=to_a && x[1];
assign a=to_b ? {3'b0,z[4:0]} ^ {3'b0,y[4:0]} :
         to_a ? {5'b0,y[2:0]} : {7'b0,y[0]};
assign b=to_b ? 8'd5 : to_a ? 8'd3 : 8'd1;
assign c={5'b0,to_b,to_a,1'b1};
endmodule
