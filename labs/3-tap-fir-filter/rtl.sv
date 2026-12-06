module circuit(input logic clk,reset,enable,input logic [7:0] sample_in,
 output logic [7:0] filtered);
 logic [7:0] delay1,delay2;
 wire [9:0] sum={2'b00,sample_in}+{2'b00,delay1}+{2'b00,delay2};
 always @(posedge clk) begin
  if(reset) begin delay1<=0;delay2<=0;filtered<=0;end
  else if(enable) begin
   delay1<=sample_in;delay2<=delay1;filtered<=sum/10'd3;
  end
 end
endmodule
