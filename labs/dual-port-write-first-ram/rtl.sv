module lab(
 input wire clk,
 input wire reset,
 input wire write_en,
 input wire read_en,
 input wire [2:0] wa,
 input wire [2:0] ra,
 input wire [7:0] payload,
 output reg valid,
 output reg [7:0] value_out
);

reg [7:0] mem[0:7];
reg [7:0] written;
always @(posedge clk) begin
 if(reset) begin written<=0; valid<=0; value_out<=0; end
 else begin
  valid<=read_en && (written[ra] || (write_en && wa==ra));
  if(write_en) begin mem[wa]<=payload; written[wa]<=1; end
  if(read_en) begin
   if(write_en && wa==ra) value_out<=payload;
   else if(written[ra]) value_out<=mem[ra];
  end
 end
end
endmodule
