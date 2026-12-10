module lab(
 input wire clk,
 input wire reset,
 input wire [1:0] fmt,
 input wire [7:0] encoded,
 output reg [7:0] value,
 output wire negative
);

always @* begin
 case(fmt)
  0:value={4'b0,encoded[3:0]};
  1:value={{4{encoded[3]}},encoded[3:0]};
  2:value={{2{encoded[4]}},encoded[4:0],1'b0};
  default:value={encoded[7:2],2'b0};
 endcase
end
assign negative=(fmt==1||fmt==2)&&value[7];
endmodule
