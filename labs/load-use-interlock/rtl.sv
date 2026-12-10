module lab(
 input wire clk,
 input wire reset,
 input wire load_valid,
 input wire [2:0] load_rd,
 input wire consumer_valid,
 input wire [2:0] rs_a,
 input wire [2:0] rs_b,
 input wire use_a,
 input wire use_b,
 output wire stall,
 output wire pc_advance,
 output wire bubble
);

wire reads_load=(use_a&&load_rd==rs_a)||(use_b&&load_rd==rs_b);
assign stall=consumer_valid && load_valid && load_rd!=0 && reads_load;
assign pc_advance=!stall;
assign bubble=stall;
endmodule
