module lab(
 input wire wclk,
 input wire rclk,
 input wire reset,
 input wire src_tick,
 input wire dst_tick,
 input wire push,
 input wire pop,
 input wire [7:0] value_in,
 output wire full,
 output wire empty,
 output wire valid,
 output wire [7:0] value_out
);

circuit baseline(.write_clk(wclk),.read_clk(rclk),.write_reset(reset),.read_reset(reset),
 .write_enable(push),.read_enable(pop),.write_data(value_in),.read_data(value_out),
 .read_valid(valid),.full(full),.empty(empty));
endmodule
