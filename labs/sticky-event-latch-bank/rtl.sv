module lab(input wire clk, input wire reset, input wire [3:0] event_in, input wire [3:0] clear, output reg [3:0] flags);
always @(posedge clk) begin
 if(reset) flags<=0;
 else flags<=(flags & ~clear) | event_in;
end
endmodule
