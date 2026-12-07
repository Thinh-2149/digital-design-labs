module lab(input wire clk, input wire reset, input wire abort, input wire bit_in, output wire [1:0] state, output wire match_pulse, output reg aborted);
circuit baseline(.clk(clk),.reset(reset|abort),.bit_in(bit_in),.state(state),.match_pulse(match_pulse));
always @(posedge clk) aborted <= !reset && abort && (state != 2'd0);
endmodule
