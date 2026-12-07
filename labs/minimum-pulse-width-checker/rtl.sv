module lab(input wire clk, input wire reset, input wire sample, output reg [3:0] running_width, output reg [3:0] reported_width, output reg valid, output reg too_short);
always @(posedge clk) begin
 reported_width<=0; valid<=0; too_short<=0;
 if(reset) running_width<=0;
 else if(sample) begin if(running_width!=4'd15) running_width<=running_width+1'b1; end
 else if(running_width!=0) begin
  reported_width<=running_width; valid<=running_width>=3; too_short<=running_width<3; running_width<=0;
 end
end
endmodule
