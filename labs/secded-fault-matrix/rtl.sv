module lab(
 input wire clk,
 input wire reset,
 input wire write_en,
 input wire read_en,
 input wire inj,
 input wire [3:0] addr,
 input wire [7:0] payload,
 input wire [12:0] mask,
 output wire valid,
 output wire corrected,
 output wire double_err,
 output wire [3:0] syndrome,
 output wire [7:0] value_out
);

circuit baseline(.clk(clk),.reset(reset),.write_enable(write_en),.read_enable(read_en),
 .inject_enable(inj),.address(addr),.write_data(payload),.flip_mask(mask),.read_data(value_out),
 .valid(valid),.corrected(corrected),.double_error(double_err),.syndrome(syndrome));
endmodule
