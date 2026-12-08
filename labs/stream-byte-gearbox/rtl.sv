module lab(
 input wire clk,
 input wire reset,
 input wire in_valid,
 input wire out_ready,
 input wire [7:0] byte_in,
 output reg [1:0] count,
 output wire out_valid,
 output wire in_ready,
 output reg [15:0] word_out
);

reg [7:0] low_byte;
assign out_valid=count==2;
assign in_ready=!out_valid || out_ready;
always @(posedge clk) begin
 if(reset) begin count<=0; low_byte<=0; word_out<=0; end
 else if(in_ready) begin
  if(in_valid) begin
   if(count==1) begin word_out<={byte_in,low_byte}; count<=2; end
   else begin low_byte<=byte_in; count<=1; end
  end else if(out_valid) count<=0;
 end
end
endmodule
