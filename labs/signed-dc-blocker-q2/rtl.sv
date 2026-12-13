module lab(input wire clk,reset,input wire [7:0] x,y,z,output wire [7:0] a,b,c);
reg signed [15:0] last;
reg signed [15:0] filtered;
wire signed [15:0] input_sample={{8{x[7]}},x};
wire signed [15:0] decay=filtered-(filtered>>>2);
always @(posedge clk) begin
 if(reset) begin last<=0;filtered<=0;end
 else if(y[0]) begin filtered<=input_sample-last+decay;last<=input_sample;end
end
assign a=filtered[7:0];
assign b=filtered[15:8];
assign c={7'b0,y[0]};
endmodule
