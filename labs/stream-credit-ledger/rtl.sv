module lab(
 input wire clk,
 input wire reset,
 input wire issue,
 input wire returned,
 output reg [2:0] credits,
 output wire empty,
 output reg sent
);

always @(posedge clk) begin
 sent<=!reset && issue && (credits!=0 || returned);
 if(reset) credits<=4;
 else case({issue,returned})
  2'b10: if(credits!=0) credits<=credits-1'b1;
  2'b01: if(credits!=4) credits<=credits+1'b1;
  default: credits<=credits;
 endcase
end
assign empty=credits==0;
endmodule
