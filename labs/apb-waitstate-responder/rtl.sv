module lab(
 input wire clk,
 input wire reset,
 input wire psel,
 input wire penable,
 input wire [2:0] wait_cfg,
 output reg [2:0] remaining,
 output reg complete
);

reg pending, served;
always @(posedge clk) begin
 complete<=0;
 if(reset || !psel) begin pending<=0; served<=0; remaining<=0; end
 else if(!penable) begin pending<=1; served<=0; remaining<=wait_cfg; end
 else if(pending && !served) begin
  if(remaining!=0) remaining<=remaining-1'b1;
  else begin complete<=1; served<=1; end
 end
end
endmodule
