module lab(input wire clk, input wire reset, input wire start, input wire [2:0] count, input wire enable, input wire cancel, output reg [2:0] left, output reg pulse, output reg done);
always @(posedge clk) begin
 pulse<=0; done<=0;
 if(reset || cancel) left<=0;
 else if(left!=0) begin
  if(enable) begin left<=left-1'b1; pulse<=1; done<=left==1; end
 end else if(start) left<=count;
end
endmodule
