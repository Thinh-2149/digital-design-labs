module lab(
 input wire clk,
 input wire reset,
 input wire tick_en,
 output reg [3:0] x,
 output reg [2:0] y,
 output wire visible,
 output wire hsync,
 output wire vsync
);

always @(posedge clk) begin
 if(reset) begin x<=0;y<=0;end
 else if(tick_en) begin
  if(x==11) begin x<=0;y<=y==7?0:y+1'b1;end
  else x<=x+1'b1;
 end
end
assign visible=x<8&&y<5;
assign hsync=x>=9&&x<11;
assign vsync=y==6;
endmodule
