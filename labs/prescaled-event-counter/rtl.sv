module lab(input wire clk, input wire reset, input wire qualify, output reg [1:0] count_mod4, output reg tick);
always @(posedge clk) begin
 if(reset) begin count_mod4<=0; tick<=0;end
 else begin
  tick<=qualify && count_mod4==2'd3;
  if(qualify) count_mod4<=count_mod4+1'b1;
 end
end
endmodule
