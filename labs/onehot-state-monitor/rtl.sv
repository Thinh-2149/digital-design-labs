module lab(input wire [7:0] state, output wire valid, output wire empty, output wire multi, output reg [2:0] index);
assign empty = state==0;
assign multi = (state & (state-8'd1))!=0;
assign valid = !empty && !multi;
always @* begin
 index=0;
 if(valid) for(integer k=0;k<8;k=k+1) if(state[k]) index=k[2:0];
end
endmodule
