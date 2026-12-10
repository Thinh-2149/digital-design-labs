module lab(
 input wire clk,
 input wire reset,
 input wire [4:0] left,
 input wire [4:0] right,
 input wire [4:0] clip_l,
 input wire [4:0] clip_r,
 output wire draw,
 output wire [4:0] left_out,
 output wire [4:0] right_out,
 output wire [4:0] length
);

wire [4:0] first=left>clip_l?left:clip_l;
wire [4:0] last=right<clip_r?right:clip_r;
assign draw=first<last;
assign left_out=draw?first:0;
assign right_out=draw?last:0;
assign length=draw?last-first:0;
endmodule
