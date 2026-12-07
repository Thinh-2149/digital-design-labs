module lab(input wire clk_in, input wire enable, input wire test_enable, output reg latched, output wire gated);
always @ (clk_in or enable or test_enable) if(!clk_in) latched<=enable|test_enable;
assign gated=clk_in & latched;
endmodule
