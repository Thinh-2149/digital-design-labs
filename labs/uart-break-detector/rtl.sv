module lab(
 input wire clk,
 input wire reset,
 input wire rx,
 output reg [3:0] low_run,
 output wire break_active,
 output reg break_entry
);

always @(posedge clk) begin
 break_entry<=0;
 if(reset || rx) low_run<=0;
 else if(low_run<12) begin
  low_run<=low_run+1'b1;
  break_entry<=low_run==11;
 end
end
assign break_active=low_run==12;
endmodule
