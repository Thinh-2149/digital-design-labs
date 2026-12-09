module lab(
 input wire clk,
 input wire reset,
 input wire push,
 input wire pop,
 output reg [3:0] count,
 output wire almost_empty,
 output wire almost_full
);

always @(posedge clk) begin
 if(reset) count<=0;
 else case({push,pop})
  2'b10: if(count<8) count<=count+1'b1;
  2'b01: if(count>0) count<=count-1'b1;
  default: count<=count;
 endcase
end
assign almost_empty=count<=2;
assign almost_full=count>=6;
endmodule
