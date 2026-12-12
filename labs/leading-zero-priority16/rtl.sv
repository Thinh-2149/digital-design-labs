module lab(input wire clk, reset, input wire [7:0] x,y,z, output wire [7:0] a,b,c);
wire [15:0] word={x,y};
reg [7:0] leading;
integer i;
always @* begin
  leading=16;
  for(i=0;i<16;i=i+1) if(word[i]) leading=15-i;
end
assign a=leading;assign b={7'b0,word==0};assign c=word==0?8'd255:8'd15-leading;
endmodule
