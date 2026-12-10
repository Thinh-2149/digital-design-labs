module lab(
 input wire clk,
 input wire reset,
 input wire step,
 input wire [7:0] rom0,
 input wire [7:0] rom1,
 input wire [7:0] rom2,
 input wire [7:0] rom3,
 input wire [7:0] rom4,
 input wire [7:0] rom5,
 input wire [7:0] rom6,
 input wire [7:0] rom7,
 input wire [7:0] rom8,
 input wire [7:0] rom9,
 input wire [7:0] rom10,
 input wire [7:0] rom11,
 input wire [7:0] rom12,
 input wire [7:0] rom13,
 input wire [7:0] rom14,
 input wire [7:0] rom15,
 output wire [3:0] fetch,
 output wire [3:0] acc,
 output wire halt,
 output wire retired,
 output wire [3:0] ret_pc,
 output wire flushed,
 output wire forwarded,
 output wire [7:0] flush_count
);
wire [7:0] inst = fetch==4'd0 ? rom0 : fetch==4'd1 ? rom1 : fetch==4'd2 ? rom2 : fetch==4'd3 ? rom3 : fetch==4'd4 ? rom4 : fetch==4'd5 ? rom5 : fetch==4'd6 ? rom6 : fetch==4'd7 ? rom7 : fetch==4'd8 ? rom8 : fetch==4'd9 ? rom9 : fetch==4'd10 ? rom10 : fetch==4'd11 ? rom11 : fetch==4'd12 ? rom12 : fetch==4'd13 ? rom13 : fetch==4'd14 ? rom14 : rom15;

wire hit_flush, hit_forward;
circuit baseline(.clk(clk),.reset(reset),.step(step),.instruction(inst),.fetch_address(fetch),
 .accumulator(acc),.halted(halt),.retired(retired),.retired_address(ret_pc),.flushed(hit_flush),.forwarded(hit_forward));

assign flushed=hit_flush;
assign forwarded=hit_forward;
reg [7:0] persisted;
always @(posedge clk) if(reset) persisted<=0; else if(hit_flush) persisted<=persisted+1'b1;
assign flush_count=persisted+{7'b0,hit_flush};
endmodule
