module lab(
 input wire clk,
 input wire reset,
 input wire [2:0] rs,
 input wire [7:0] rf_value,
 input wire young_en,
 input wire [2:0] young_rd,
 input wire [7:0] young_value,
 input wire old_en,
 input wire [2:0] old_rd,
 input wire [7:0] old_value,
 output wire [7:0] value,
 output wire [1:0] via
);

wire young=young_en&&young_rd==rs;
wire older=old_en&&old_rd==rs;
assign via=rs==0 ? 0 : young ? 2 : older ? 1 : 0;
assign value=rs==0 ? 0 : young ? young_value : older ? old_value : rf_value;
endmodule
