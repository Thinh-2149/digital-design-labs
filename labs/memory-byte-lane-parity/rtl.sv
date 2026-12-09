module lab(
 input wire clk,
 input wire reset,
 input wire [31:0] word,
 input wire [3:0] parity_in,
 output wire [3:0] parity_expected,
 output wire [3:0] mismatch
);

genvar lane;
generate for(lane=0;lane<4;lane=lane+1) begin: gen_lane
 assign parity_expected[lane]=^word[8*lane+:8];
end endgenerate
assign mismatch=parity_expected^parity_in;
endmodule
