module lab(
 input wire clk,
 input wire reset,
 input wire [31:0] old,
 input wire [31:0] new_data,
 input wire [3:0] mask,
 output wire [31:0] merged
);

genvar lane;
generate for(lane=0;lane<4;lane=lane+1) begin: write_lane
 assign merged[8*lane+:8]=mask[lane] ? new_data[8*lane+:8] : old[8*lane+:8];
end endgenerate
endmodule
