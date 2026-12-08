module lab(
 input wire clk,
 input wire reset,
 input wire cs_n,
 output reg [1:0] guard_left,
 output wire allow_start
);

always @(posedge clk) begin
 if(reset) guard_left<=0;
 else if(!cs_n) guard_left<=3;
 else if(guard_left!=0) guard_left<=guard_left-1'b1;
end
assign allow_start=cs_n && guard_left==0;
endmodule
