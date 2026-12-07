module lab(input wire clk, input wire reset, input wire [8:0] duty_next, output reg [7:0] phase, output reg [8:0] duty_active, output wire pulse);
always @(posedge clk) begin
 if(reset || phase == 8'd255) begin
  phase <= 0;
  duty_active <= duty_next > 9'd256 ? 9'd256 : duty_next;
 end else phase <= phase + 1'b1;
end
assign pulse = {1'b0,phase} < duty_active;
endmodule
