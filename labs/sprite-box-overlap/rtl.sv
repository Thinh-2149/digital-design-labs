module lab(
 input wire clk,
 input wire reset,
 input wire [3:0] ax,
 input wire [3:0] ay,
 input wire [2:0] aw,
 input wire [2:0] ah,
 input wire [3:0] bx,
 input wire [3:0] by,
 input wire [2:0] bw,
 input wire [2:0] bh,
 output wire overlap,
 output wire [6:0] area
);

wire [4:0] a_right={1'b0,ax}+aw, b_right={1'b0,bx}+bw;
wire [4:0] a_bottom={1'b0,ay}+ah, b_bottom={1'b0,by}+bh;
wire [4:0] left_edge=ax>bx?ax:bx, top_edge=ay>by?ay:by;
wire [4:0] right_edge=a_right<b_right?a_right:b_right, bottom_edge=a_bottom<b_bottom?a_bottom:b_bottom;
assign overlap=right_edge>left_edge && bottom_edge>top_edge;
assign area=overlap?(right_edge-left_edge)*(bottom_edge-top_edge):0;
endmodule
