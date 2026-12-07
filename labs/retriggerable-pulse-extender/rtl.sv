module lab(input wire clk, input wire reset, input wire trigger, output wire active, output reg [2:0] remaining);
always @(posedge clk) begin
 if(reset) remaining <= 0;
 else if(trigger) remaining <= 3'd4;
 else if(remaining!=0) remaining <= remaining - 1'b1;
end
assign active = remaining != 0;
endmodule
